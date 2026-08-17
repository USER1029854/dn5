# WithdrawVault — `0x482b9d04587c77e1d6dc00ff6a3a07830a24e3e5` (n60)

**Status:** unverified → recovered.  **Build tag:** `0x006e0e88…` = `XHL_MAINNET_20260421_WITHDRAWVAULT_R3`-family.
**Owner:** `0xc2c34b…`.  **Config:** ConfigHub.  **EIP-712 domain:** `name="WithdrawVault"`,
`version="1"`, `chainId=56`; domain separator `0x4a24bf81…`.
**Currently holds:** ~1,997 USDT.

## Functions (recovered — `decompiled/decompiled.sol`)
- **`signedWithdraw(uint256 id, uint256 amount, uint256 deadline, bytes sig)` (`fe55892d`) —
  signer-gated.** Same EIP-712 + ECDSA(`signer()`) + N/2 malleability + per-`id` replay guard as
  SettlementVault, then pays out. Simulation with id=1 returned **`"Already withdrawn END"`** →
  id 1 already consumed; the signature/replay machinery is live and in use.
- **`abe73ef5(uint256)` — permissionless entry** (reverts at `transfer amount exceeds balance`
  from a bare caller); a deposit/settlement-style intake. See decompiled body for the exact flow.
- `withdrawToken(…)` (`01e33667`) admin-only · `setConfig` owner · `eip712Domain`/`getDomainSeparator` · `913fdd1a(uint256)` view.

## Trust / risk
Identical shape to SettlementVault: payouts authorized by the off-chain **signer**; reserve
removable by **admin**. Same open question on recipient-binding of the signed struct
(`UNRESOLVED.md` §1).
