# Integrity checks — are the surroundings what they claim to be?

Checked against real upstream / canonical deployments, not against copies shipped with the project.

## Pancake pairs — genuine (byte-identical to canonical)
Both XHL pairs share runtime codehash `60e4bcb14447615a…`. Compared to two independent,
long-standing canonical Pancake v2 pairs:

| Pair | Address | runtime codehash | matches XHL pair? |
|---|---|---|---|
| XHL SFOX/USDT | `0x59de8635…` | `60e4bcb14447615a…` | — |
| XHL FOX/USDT | `0x2ca0e10b…` | `60e4bcb14447615a…` | ✓ (same as each other) |
| canonical WBNB/BUSD | `0x58F87685…` | `60e4bcb14447615a…` | ✓ |
| canonical CAKE/WBNB | `0x0eD7e529…` | `60e4bcb14447615a…` | ✓ |

→ The pairs are **stock Pancake v2 pairs**, not a doctored AMM. (Pancake v2 pairs keep token0/
token1 in storage, not immutables, so all genuine pairs share identical runtime bytecode.)

## Router / Factory — canonical addresses
- Router `0x10ed43c718714eb63d5aa57b78b54704e256024e` = the canonical PancakeRouter v2 address.
- Factory `0xca143ce32fe78f1f7019d7d551a6402fc5350c73` = the canonical PancakeFactory v2 address.
- Both are present as verified source under `contracts/external/`. The vaults reach the router
  only via `ConfigHub.dexRouter()`, whose value is the canonical router (see `state/config.md`).

## FOX / SFOX — OpenZeppelin baseline
FOX and SFOX are verified source and inherit stock `@openzeppelin/contracts` `ERC20` + `Ownable`
(imports visible in `contracts/target/FOXToken/source/` and `…/SFOXToken/source/`). The custom
surface is the **tax / settlement logic**, not the ERC-20 core:
- FOX: fixed supply `1e9`, 3% buy/sell tax to 3 channels, `enableTrading`, `setMiningPool`. No `mint`.
- SFOX: fixed supply `13.1M`, 3.5% buy/sell + **25% profit tax** priced from spot
  `getAmountsOut`, `recycle()` (moves SFOX pair→vault + `sync()`), operator-gated.
- Note for the audit: SFOX's profit-tax path *does* read a spot AMM quote
  (`_getUsdtValue` → `getAmountsOut`) inside a transfer hook — a spot-price dependency worth a
  look, though it governs a tax amount, not a mint. Neither token grants mint authority to the
  vaults (they are fixed-supply), so no "separate contract can mint the token" vector exists here.

## Deployer-cluster provenance
All target contracts resolve exactly to CREATE addresses of EOA `0xc2c34b…` at the nonces
recorded in `evidence/addressbook.json` (verified: nonce 61/62/63 = SettlementVault/SFOX/FOX,
etc.). Build tags read on-chain (`BUILD_TAG()`) confirm the `XHL_MAINNET_20260421_*_R#` family.
