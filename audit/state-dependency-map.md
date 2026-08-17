# Artifact 2 — State-dependency map & composition analysis

For each piece of trusted state: who writes it, who reads-and-trusts it, and whether an
unprivileged attacker can reach the writer before the reader to profit. Then the multi-function
sequences, repetition, and boundary cases actually worked, with why each is safe.

## A. Trusted-state inventory (writer → reader)

| State | Writer(s) | Reader(s) that trust it | Unprivileged writer? |
|---|---|---|---|
| **ConfigHub registry** (owner, admin, signer, foxToken, sfoxToken, payToken, dexRouter, sfoxUsdtPair, deposit/withdraw/settlement vault, `operators[]`) | ConfigHub owner-only setters | **every vault**, each call: `signer()`, `payToken()`, `sfoxToken()`, `dexRouter()`, `requireAdmin/Operator` | **No** — all setters `require msg.sender==owner`. No self-grant path (read every setter in `ConfigHub/decompiled`). |
| **DepositVault.userDeposited[user]** | `deposit()` (adds caller's own USDT) | `userDeposited()` view only | Yes, but only your own balance up by your own deposit — no reader pays out from it (payouts are signature-bound), so nothing to harvest. |
| **DepositVault.lpExecuted[id]** | `executeLp()` (operator) | `executeLp()` one-shot guard | No (operator-only). |
| **SettlementVault.used[id]**, **WithdrawVault.used[id]** | redeem/withdraw, after sig check | same fn's `!used[id]` replay guard | No — to set a fresh id you must pass the signer-signature over that id. |
| **SettlementVault.ratioA/B, param30** (63/7/30) | `setRatio()` (admin) | (redeem/settle math) | No (admin-only). |
| **Vault token balances** (SFOX reserve, USDT) | deposit-in, executeLp, redeem-swap, `withdrawToken` (admin), SFOX `recycle` (operator) | redeem: `SFOX.balanceOf(this)` ("Insufficient SFOX reserve"); router calls | Balances rise via deposits (safe) and fall only via signer-signed redeem or admin/operator actions. |
| **Pancake SFOX/USDT pair reserves** (external) | anyone (swap/mint/burn), executeLp, redeem, recycle | redeem `getAmountsIn`; SFOX `_getUsdtValue` (profit tax) | **Yes** — this is the only attacker-writable input a reader trusts. Analyzed in §B.2 / §B.7. |

## B. Sequences, repetition, boundaries examined

**B.1 deposit → (off-chain sign) → redeem.** The on-chain `userDeposited` counter is *not* read by
any redeem/withdraw path; redemption trusts the **signer's signature**, not chain state. The two
halves are decoupled, so inflating/altering `userDeposited` (only possible with your own USDT)
buys nothing. No composition bug. *(The off-chain ledger that turns deposits into signed
vouchers is out of chain scope — see AUDIT.md §Off-chain.)*

**B.2 Reserve manipulation → redeem (flash-loan the pair, then price off it).** `redeemPrincipal`
computes `getAmountsIn(amount)` on the live SFOX/USDT pair to decide how much SFOX to swap, then
pays the **signed `amount` USDT** to the caller. The payout is fixed by the signature regardless
of reserves; moving the pair only changes how much SFOX the *vault* spends (moving it against the
attacker costs the attacker the spread and hands the excess to the pool/LPs, not to the attacker;
moving it the other way *saves* the vault SFOX). No configuration of reserves lets the caller
receive more than the signed `amount`. Requires a valid voucher (signer) to even enter. **Not
profitable; not a finding.**

**B.3 Replay of a voucher (same contract).** `used[id]` is set atomically after the signature
check and re-checked as `!used[id]` on entry; the id is a signed field. A voucher cannot be
redeemed twice. **Safe.**

**B.4 Cross-contract / cross-revision signature replay.** SettlementVault, WithdrawVault, and each
ClaimRouter build an EIP-712 domain with `verifyingContract = address(this)` and a distinct
`name` ("SettlementVault"/"WithdrawVault"/"ClaimWithTradeRouter"); the on-chain
`getDomainSeparator()` values differ (`0x680bc33f…` vs `0x4a24bf81…` vs the router's). A signature
built for one contract fails `recovered==signer` on another because the digest differs. The R1/R2
sibling deployments share the `name` but differ in `verifyingContract`, so their domain separators
differ too — **no cross-deployment replay.** (Verified by the differing on-chain domain separators.)

**B.5 Repetition / splitting.** Vouchers are indivisible signed tuples `(id, amount, …)`; you
cannot split one voucher's `amount` into many redemptions, and each additional redemption needs
its own signer-signed id. There is no per-call rounding an attacker can farm because the payout is
an exact signed integer, not a quotient of contracting state. `N` small redemptions require `N`
signed vouchers and return exactly their summed signed amounts. **No splitting gain.**

**B.6 Boundary crossing.** The only time boundary is a per-voucher `deadline` (`require
block.timestamp ≤ deadline`); there is no epoch/accumulator/index that advances between two calls
and is read inconsistently. Crossing `deadline` only *disables* a voucher. **No boundary bug.**

**B.7 SFOX profit-tax spot read (`_getUsdtValue` → `getAmountsOut`).** On a taxed SFOX *sell*, the
25% profit tax is priced from a spot AMM quote. An attacker can flash-distort the pair to lower
the computed profit and thus their **own** tax. But (a) the gain is bounded by the attacker's own
sell size and scales with their position — it fails the disproportionality bar; (b) it is tax
*avoidance on their own tokens*, not extraction of others' funds; (c) SFOX transfers are gated by
`tradingEnabled`/`isExempt`. **Not a qualifying economic finding.**

**B.8 ClaimRouter (n109/n110) → SettlementVault.** The routers are **not** operator/admin/owner of
any vault, hold **0** tokens, and have **no standing approval** from any vault (checked on-chain).
Any value they extract from the SettlementVault must go through `redeemPrincipal`, which still
requires a signer signature and pays `msg.sender` (the router). So a flaw in the routers' own
(opaque) 3-signature logic cannot reach the SettlementVault's 2,000,000-SFOX reserve. Value at
risk inside the routers themselves is ~0 (n106 holds 13.71 FOX ≈ $0). **Bounded; see UNRESOLVED.**

**B.9 executeLp / recycle (operator).** `DepositVault.executeLp` (swap+addLiquidity) and SFOX
`recycle` (pair→vault + `sync`) both `requireOperator`. An unprivileged attacker cannot call them,
so any composition that needs them to move first is out of reach (staging them is
operator/front-running territory, excluded). **No unprivileged sequence.**

## C. Conclusion of the composition pass
The only attacker-writable input any reader trusts is the Pancake pair reserve, and every reader
that touches it either pays a signature-fixed amount (redeem) or taxes the attacker's own position
(SFOX). Every other trusted-state writer is owner/admin/operator-gated or is the caller funding
themselves. No two individually-locked functions compose into an open door for an unprivileged
actor. The system's entire value-exit surface funnels through one control: a valid `config.signer()`
signature — which moves the security question off-chain (AUDIT.md §Off-chain).
