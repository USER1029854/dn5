# SettlementVault — `0x713b5b975d21fc8c182a1cf37daf42709e1ac727` (n61)

**Status:** unverified → recovered.  **Build tag:** `0x8570605f…` =
**`XHL_MAINNET_20260421_SETTLEMENTVAULT_R3`** (preimage recovered).
**Owner:** `0xc2c34b…`.  **Config:** ConfigHub.  **EIP-712 domain:** `name="SettlementVault"`,
`version="1"`, `chainId=56`, `verifyingContract=self`; domain separator `0x680bc33f…`.
**Currently holds:** **2,000,000 SFOX** (redemption reserve; matches SFOXToken `INTERACTION_AMOUNT`) · ~19 USDT.

## Functions (recovered — `decompiled/decompiled.sol`)
- **`redeemPrincipal(uint256 id, uint256 amount, uint256 arg2, uint256 deadline, bytes sig)`
  (`960a60a9`; twin `62de52a8`) — signer-gated.**
  `nonReentrant`; `require block.timestamp <= deadline` (`"Already redeemed"`);
  `require amount>0`; `require !used[id]` (replay guard); binds `chainId==56 && address(this)`;
  fetches `ConfigHub.signer()`; ECDSA-recovers `sig` with the secp256k1 **N/2 malleability
  check** (`0x7fff…20a0`) and requires signer match (else `ECDSAInvalidSignature`); marks
  `used[id]`; then reads `sfoxToken`/`payToken`/`dexRouter`, computes SFOX input via
  **`getAmountsIn(amount, …)`**, requires SFOX reserve sufficient (`"Insufficient SFOX reserve"`),
  `approve` router, `swapExactTokensForTokens(…)` SFOX→USDT, and `transfer(msg.sender, amount)`
  USDT; emits **`PrincipalRedeemed(msg.sender, id, amount, …)`**.
  Simulation with a dummy signature reaches `ECDSAInvalidSignature` → the signature gate is the
  live control, and the amount is a **signed field**, not a spot-price computation.
- **`setRatio(uint256 a, uint256 b)` (`fcedffd7`) — admin-only**; requires `a+b ≤ 100`; sets
  `ratioA`(=63) and `ratioB`(=7). A third param `param30`(=30) is also stored. Meaning is a
  fee/split; exact use is in the decompiled body.
- **`withdrawToken(address,address,uint256)` (`01e33667`) — admin-only.** Can remove the SFOX
  reserve that backs redemptions.
- `isUsed(uint256)` (`3357998a`/`ca313e56`) views · `eip712Domain()` · `getDomainSeparator()` ·
  `setConfig` (owner) · ownership fns.

## Trust / risk summary
Solvency of redemptions depends on (a) the **signer key** (any signed `amount` is paid, capped
only by the SFOX reserve + swap output) and (b) the reserve not being pulled by **admin
`withdrawToken`**. The `getAmountsIn`→swap only *sources* USDT to satisfy a signed amount; the
payout size is authorized off-chain. **Open (HIGH):** whether the signed struct binds the
redeemer — if not, vouchers are front-runnable (`UNRESOLVED.md` §1). Redemption `id=1` on the
sibling WithdrawVault is already consumed → the system is in real use.
