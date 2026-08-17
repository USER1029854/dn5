# Unresolved — what remains opaque, and what it hides

Everything in the value path was decompiled, constant-extracted, and simulated (nothing is a
black box). The items below are the residue: things the deployed code cannot show, or that
resisted recovery. Each is listed with the specific question it leaves open and the evidence
that bounds it.

---

## 1. Signed-voucher typehashes — does the signature bind the recipient? (HIGH)

`SettlementVault` and `WithdrawVault` verify an EIP-712 signature from `ConfigHub.signer()` and
then pay **`msg.sender`** (confirmed in the decompilation: `SettlementVault.redeemPrincipal`
transfers to `msg.sender`, `contracts/target/SettlementVault_0x713b5b/decompiled/decompiled.sol`
line ~244–247).

The struct **typehash preimages were not recovered** — 7 candidate PUSH32 words
(`c203fb48…`, `e9859620…`, `dcb8bc4e…`, `c9c2a43e…`, `c89efdaa…`, `f279e6a1…`, `dcc974e7…`)
survived ~14M brute-force type-strings. See each vault's `constants.md`.

**Open question:** if the signed struct does **not** include the redeemer address, any observer
who sees a pending voucher in the mempool can call the redeem function first and receive the
payout (voucher theft / front-run). If it *does* bind the recipient, this is a non-issue.

**Evidence that bounds it:**
- Domain is recovered: `name="SettlementVault"`/`"WithdrawVault"`, `version="1"`, `chainId=56`,
  `verifyingContract=self`; domain separators `0x680bc33f…` / `0x4a24bf81…` (match on-chain
  `getDomainSeparator()`).
- The signed message derives from `msg.data[4:68]` = (arg0=id, arg1=amount) plus more; the
  decompilation shows the recipient used for payment is `msg.sender`, not a signed field that
  was decoded — but heimdall does not make the hash preimage explicit enough to be certain.
- Replay is prevented per-id (`storage_map_g[id]` marked used; simulation of `WithdrawVault`
  with id=1 returned `"Already withdrawn"`, i.e. id 1 is already consumed → the system is in
  real use).

**To close:** recover the type string (a valid historical redeem transaction's signature +
calldata would reveal the signed digest, or the backend/source could disclose it), then check
whether the redeemer address is a field.

## 2. `withdrawToken` internal logic partially recovered (MEDIUM)

`withdrawToken(address,address,uint256)` (`01e33667`) and `e5711e8b(address,address,uint256)`
appear on every vault/pool. Simulation proves they are **admin-gated** (`"Not admin"` for an
unprivileged caller) and move tokens. heimdall emitted only a trivial stub for `01e33667`
(it mis-typed the function), so the *internal* details — any cap, allow-list of tokens, or
event — are not fully recovered. **Question:** can admin pull *arbitrary* tokens with no bound?
Balances at risk if unbounded: ~130k LP + 2,000,000 SFOX + 900,000,000 FOX + USDT.
**Bound:** the guard is confirmed admin-only; the args are (token, to, amount), consistent with
an unrestricted transfer.

## 3. Late multi-voucher routers n109 / n110 (MEDIUM)

`0x91f3b19…` and `0xef3fef…` expose `326d62af(uint256×6, bytes, bytes, bytes)` and
`25cdb5b5(…)` — functions taking **three signatures** and calling `SettlementVault`
(`setSettlementVault`/`settlementVault()` present). Decompiled
(`contracts/related/Late_0x91f3b1/`, `…/Late_0xef3fef/`) but the **three-signature aggregation
semantics** (whose keys, threshold, replay scope across the batch) are not fully pinned.
**Question:** do these routers weaken or bypass the single-signer check by aggregating vouchers?
They are in the value path (can drive SettlementVault). **Bound:** they read the same ConfigHub
and their own EIP-712 domains; owner = deployer.

## 4. Off-chain backend + signer key (STRUCTURAL — cannot be resolved on-chain)

The chain never checks *why* a voucher was signed. The backend that computes voucher amounts
and the custody of the **signer key `0xdfccce35…`** are outside any bytecode.
**Question / failure mode:**
- If the signer key is hot/compromised → sign a max-value voucher and drain the
  SettlementVault/WithdrawVault reserves.
- If the backend mis-accounts (double-credits, wrong price) → over-signs legitimate-looking
  vouchers; on-chain everything looks valid.
**Evidence:** signer is a live EOA with **nonce ~2967** (heavy automated use) and is *also* an
operator; the vaults hold real reserves (2,000,000 SFOX earmarked, matching SFOXToken's
`INTERACTION_AMOUNT = 2,000,000`). Documented in `state/off_chain.md`.

## 5. Minor

- `sfoxToken` hook `0f23cbaa` invoked at the end of `DepositVault.deposit` — labeled
  tentatively as `recycle()`/sync-style; low impact, not fully confirmed.
- A few ConfigHub address-arg setters (e.g. `460e5e45`, `6c19e783`, `cd866f94`, `dea867fa`,
  `e5245a8f`, `704b6c02`, `b68c3475`, `fe560792`, `f72f863b`) are owner-gated (simulation) but
  not each individually decompiled; they are per-field registry setters.

---

### Not unresolved (recorded so nobody re-checks)
- Verified source present and complete for FOX, SFOX, USDT, PancakeRouter, PancakeFactory, both pairs.
- Both Pancake pairs are byte-identical to canonical Pancake v2 pairs (`integrity/checks.md`).
- The vaults hardcode no addresses; the lone PUSH20 "address" `0x29b4b3b7…` in SettlementVault
  is a scanner artifact (codelen 0, nonce 0) — not a real dependency.
