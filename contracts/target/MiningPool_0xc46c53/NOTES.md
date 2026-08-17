# MiningPool — `0xc46c53164b25a6876f4f8a854a7869db76f63b45` (n101)

**Status:** unverified → recovered.  **Owner:** `0xc2c34b…`.  **Config:** ConfigHub.
**Currently holds:** **900,000,000 FOX** — the entire 90% "mining allocation" the FOX token
constructor earmarks (see `contracts/target/FOXToken/source/`).

## Functions (recovered — `decompiled/decompiled.sol`)
Minimal: `config()` · `setConfig(address)` (owner) · `owner`/`transfer`/`renounceOwnership` ·
one view `e3d670d7(address)` (a per-user getter) · **`withdrawToken(address,address,uint256)`
(`01e33667`) — admin-only** (simulation `"Not admin"`).

## Trust / risk
This is a **custody bucket** for 900M FOX with an admin `withdrawToken`. There is no autonomous
distribution logic recovered — FOX leaves here when the **admin** (or an off-chain-driven flow)
moves it. The 900M FOX is fully under admin/owner control. FOX is thinly traded, so the dollar
value is small versus the SFOX/USDT liquidity, but the entire mining supply is centrally held.
