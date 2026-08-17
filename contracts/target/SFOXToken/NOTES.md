# SFOXToken — `0x0660ba5aed1b279058b904b190c7186c70cef8a5` (n62)

**Status: verified source** (`source/` + `meta.json`). Stock OZ `ERC20` + `Ownable`; the custom
surface is tax/settlement, not the ERC-20 core. Build tag `XHL_MAINNET_20260421_SFOX_R4`.

Read the source directly. Points that bear on the vault system:
- **Fixed supply 13,100,000**, all minted to the deployer in the constructor — **no `mint`**.
  So no contract can inflate SFOX; the SettlementVault's 2,000,000-SFOX reserve is a fixed cut
  of this supply (`INTERACTION_AMOUNT = 2,000,000`).
- **Spot-price dependency inside a transfer hook:** `_getUsdtValue()` calls
  `IPancakeRouter.getAmountsOut(sfoxAmount, [SFOX, payToken])` to price the **25% profit tax** on
  sells. This is a live spot-AMM read in `_update`; worth review for manipulation of the *tax*
  amount (it does not mint or move principal, so it is lower-severity than a payout price).
- **`recycle()`** (operator/owner) moves SFOX from the pair back to the settlement vault to keep
  the 2M reserve, then calls `pair.sync()` — a supply/price-management lever held by operators.
- `setPair`, `setExempt`, `setRouter`, `setPayToken`, `setSettlementVault`, tax-channel setters —
  all owner-only. Trading gated by `tradingEnabled`.
