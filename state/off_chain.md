# Off-chain trust surface

XHL R3 deliberately moves value-accounting off-chain. Two off-chain actors sit in the value
path; neither has bytecode to read or a guard to simulate, so they are named and evidenced here.

## Backend signer — `0xdfccce35b6f646ab6f39cc97623296e61a4af974`
- **What it controls:** authorizes *every* withdrawal and redemption. `SettlementVault.redeemPrincipal`
  and `WithdrawVault.signedWithdraw` recover an ECDSA signature and require it equals
  `ConfigHub.signer()` (this EOA). The amount paid is a signed field, not derived from chain state.
- **What goes wrong if it decides wrongly / is compromised:** signing a maximal voucher drains
  the vault reserves that back user funds (2,000,000 SFOX in SettlementVault; USDT in
  WithdrawVault). Because the signature makes the transfer "valid", nothing on-chain stops it.
- **On-chain evidence of behavior:** the address is a live EOA with **nonce ~2967** — i.e. it has
  signed/sent thousands of transactions, consistent with an automated backend, not cold storage.
  It is *also* whitelisted as an **operator** (`ConfigHub.isOperator = true`), so the same key
  can trigger `DepositVault.executeLp`. Redemption simulations reach `ECDSAInvalidSignature`,
  confirming the signature check is the live gate.
- **Open:** key custody (hot vs. HSM), and whether the signed struct binds the recipient
  (see `UNRESOLVED.md` §1).

## Backend accounting / operator — deployer `0xc2c34b…` (operator) and the signer (operator)
- **What it controls:** `DepositVault.executeLp(id, usdtAmount, …)` decides *when* and *how much*
  pooled USDT is converted to SFOX/USDT LP, and the swap runs through PancakeRouter. The
  off-chain ledger decides each user's redeemable balance (then expressed as a signed voucher).
- **What goes wrong:** an operator that swaps with weak slippage bounds can be sandwiched
  (value leaks to MEV); a mis-accounting backend over-credits users. Both are invisible to a
  reader of the on-chain code alone.
- **On-chain evidence:** `executeLp` is operator-gated (simulation: `"Not operator"`), marks each
  `id` executed once (`"LP already executed"`), and reads router/tokens from ConfigHub.

## Why this matters for the audit
The on-chain contracts are, in effect, a **payout terminal** for an off-chain ledger. A review
that reads only the vaults will conclude "signature-gated, looks safe" and miss that the entire
solvency of the system rests on (a) the honesty/accuracy of the off-chain ledger and (b) the
custody of one signing key. Treat the signer key and the backend ledger as unaudited components
with full authority over user funds.
