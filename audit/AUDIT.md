# Security audit — XHL FOX/SFOX vault system (BNB Chain)

Scope: the eight in-scope XHL contracts (`ConfigHub`, `DepositVault`, `SettlementVault`,
`WithdrawVault`, `MiningPool`, ClaimRouters n109/n110, TradeVault n106) plus the FOX/SFOX tokens,
audited as deployed (verified source + recovered behavior in `../contracts/`). External deps
(USDT, PancakeRouter/Factory/pairs) are canonical and treated as trusted (integrity confirmed in
`../integrity/checks.md`).

Threat model as instructed: a hostile, unprivileged, well-resourced adversary with flash loans,
many addresses, atomic multi-step transactions, hostile tokens, extreme inputs, and unlimited
patience. Excluded: transaction-ordering / front-running / sandwiching, reliance on other users
acting mid-exploit, and a privileged party misusing its own legitimate powers.

## Verdict

**No economic or unauthorized-access vulnerability was found that an unprivileged attacker can
exploit.** The full externally-reachable surface (130 functions, `entry-points.md`) and the
composition surface (`state-dependency-map.md`) were both exhausted. Every path that moves value
out of the system requires a signature from `ConfigHub.signer()`; every permissionless function
only moves value *inward*; every privileged function is correctly gated with no self-grant path;
and the signing key is **not** present in any deployed bytecode.

This is a clean on-chain result **conditioned on an explicit off-chain boundary** (below). It is
not a statement that the system is safe for users — the design concentrates total authority in one
off-chain signing key and two EOAs, which is a large risk that simply falls outside the "unprivileged
attacker" scope.

## System model (audited on its own terms)

- **What backs value.** User USDT enters the vaults; `DepositVault.executeLp` converts pooled USDT
  into SFOX/USDT LP (held by DepositVault, ~130k LP). `SettlementVault` holds a **2,000,000 SFOX**
  reserve to fund redemptions; `WithdrawVault` holds USDT; `MiningPool` custodies 900,000,000 FOX.
- **Where value enters.** `DepositVault.deposit` and `WithdrawVault.abe73ef5` — both `transferFrom`
  the **caller** (you can only add your own funds).
- **Where value leaves.** `SettlementVault.redeemPrincipal` / `WithdrawVault.signedWithdraw` —
  each pays `msg.sender` an amount **carried in a backend EIP-712 voucher**; admin `withdrawToken`
  (privileged); operator `executeLp` swaps (privileged).
- **Who may do what, and how it's proven.**
  - *owner* `0xc2c34b…` — every ConfigHub setter + component `setConfig` (`msg.sender==owner`).
  - *admin* `0x3d96a600…` — `withdrawToken`, `setRatio` (`requireAdmin`).
  - *operator* {owner, signer} — `executeLp`, SFOX `recycle` (`requireOperator`).
  - *signer* `0xdfccce35…` — authorizes every payout via ECDSA over an EIP-712 struct
    (`recovered == signer`).
- **What must stay true for honest users.** (1) No payout without a signer signature bounding its
  amount. (2) No voucher replay / cross-context reuse. (3) No self-granting of owner/admin/signer/
  operator. (4) The signer/authority secrets are not readable on-chain. All four hold — see below.

## Secrets check (the mechanical pass that catches hardcoded signers)

- **Private key in bytecode: NEGATIVE.** Every PUSH constant (16–32 bytes) in all 23 collected
  contracts was treated as a secp256k1 private key and its address derived (572 candidates). **None**
  derives to `signer`, `admin`, `owner`, or any system address. The signer is set in ConfigHub
  storage by the owner, not embedded in code. Method + result reproducible from
  `../evidence/bytecode/` + `eth-keys`.
- **Signer binding actually enforced: POSITIVE.** A *syntactically valid* signature from a random
  key (valid `v`, `r,s` in range, low-`s`) was submitted to all three signed entrypoints; each
  reverted with the **custom `"Invalid signature"`** (not OZ's `ECDSAInvalidSignature`), proving the
  contract recovers the address and compares it to `config.signer()`. Forgery therefore requires the
  real key. (`WithdrawVault/decompiled` line 74 shows the explicit `recovered == signer` check.)
- **Domain/replay binding: POSITIVE.** EIP-712 domain uses `verifyingContract=self`, distinct
  `name`, `chainId=56`; per-contract `getDomainSeparator()` differs (`0x680bc33f…` vs `0x4a24bf81…`),
  so no cross-contract or cross-revision replay. Each voucher `id` is single-use (`used[id]`).

## Configuration coherence

Live values (`../state/config.md`, `../state/authority.md`) were audited against the code:
`ratioA=63, ratioB=7` satisfy the code's `a+b ≤ 100` invariant; `param30=30`; router `signatures=3`.
The ConfigHub registry points at the real, verified tokens/router/pair (USDT `0x55d398…`,
PancakeRouter `0x10ed43c7…`, SFOX/USDT pair `0x59de86…`), `stakingVault` is unset (0) and unused.
No parameter value makes a guard vacuous, a cap unreachable, or a price source that governs a
*payout* (the redeem `getAmountsIn` only sizes the SFOX spend for a signature-fixed USDT payout).
`isOperator`: owner=true, signer=true, admin=false — coherent with the code's OR-guards.

## Candidates considered and killed (rebuttals)

| Candidate | Why it fails |
|---|---|
| Forge a redeem/withdraw signature | `recovered==signer` enforced (tested); key not in bytecode. |
| Signer key / secret embedded in code | 572-candidate derivation: none matches any trusted address. |
| Voucher replay (same/other contract, other revision) | `used[id]` + per-contract domain separator; both verified. |
| Flash-loan the SFOX/USDT pair, then redeem cheaper | Payout is the signed `amount`; reserve moves change only the vault's SFOX spend, never the caller's take. No profit. |
| Split one voucher / many small redemptions to farm rounding | Vouchers are indivisible signed integers; each id single-use and signer-bound. No rounding to farm. |
| ClaimRouter (opaque 3-sig) drains SettlementVault | Routers are unprivileged, hold 0, have no vault approval; must still pass `redeemPrincipal`'s signer check. Bounded. |
| Self-grant owner/admin/signer/operator | Every ConfigHub setter is `msg.sender==owner`; no other writer. |
| Permissionless `deposit`/`abe73ef5` steal funds | They `transferFrom(msg.sender)` — pull the caller's own tokens inward only. |
| SFOX profit-tax spot manipulation | Reduces attacker's own tax; scales with own position; not disproportionate; not others' funds. |

## Off-chain boundary (must be stated, not implied away)

The on-chain result is clean **only because the contracts delegate the "how much is owed" decision
to an off-chain backend and its signing key `0xdfccce35…`.** The chain never checks *why* a voucher
was signed. Consequently:
- If the **signer key is compromised or hot**, the holder signs a maximal voucher and drains the
  SettlementVault (2,000,000 SFOX) and WithdrawVault (USDT). The contracts would accept it as valid.
- If the **backend ledger mis-accounts** (double-credit, wrong price), it over-signs
  legitimate-looking vouchers; nothing on-chain detects it.
- On-chain evidence (`../state/off_chain.md`): the signer is a live EOA with **nonce ~2967** (an
  automated hot signer, not cold), and is *also* an operator. This is the single largest exposure in
  the system and it is **unverifiable from the chain**. A review that reads only the vaults would
  wrongly conclude "signature-gated, safe."

## Centralization (in code, out of attacker-scope, stated for completeness)

- **admin `withdrawToken`** on every vault can remove all held tokens today (~130k LP + 2,000,000
  SFOX + 900,000,000 FOX + USDT). Legitimate admin power → excluded as a "finding", but it means user
  funds are fully custodial.
- **owner** can repoint `signer`, `admin`, every address, and the operator set at any time, with no
  timelock — i.e. retroactively redirect the whole system. Also custodial, also out of attacker-scope.

## Assumptions & limitations (what would change the verdict if wrong)

- **heimdall gaps.** The ClaimRouters' core `326d62af`/`25cdb5b5` (3-signature claim) and the
  `withdrawToken` bodies decompiled only partially (`../UNRESOLVED.md`). I bounded their risk
  *externally* — the routers are unprivileged, empty, and cannot reach the main reserves without a
  signer signature — so the gap does not change the unprivileged-attacker verdict. **If** those
  routers later hold funds or are granted a role/approval, their opaque signature-aggregation logic
  must be re-audited (it may accept 3 signatures under weaker conditions than the single-signer
  vaults).
- **Signed-struct typehash not recovered.** I could not brute-force the voucher typehash (~14M
  tries), so I could not confirm whether the signed struct binds the **redeemer address**. If it does
  **not**, a voucher observed in the mempool could be redeemed by another address — but realizing
  that requires front-running, which is out of scope, and it does not create an unprivileged
  self-contained theft. Flagged in `../UNRESOLVED.md` §1; verdict unchanged under the stated scope.
- **Config is a snapshot.** Balances/roles/params read at audit time; owner can change them at will.
- **External contracts trusted.** USDT and Pancake are canonical (integrity-checked); a review of
  their internals was out of scope.
