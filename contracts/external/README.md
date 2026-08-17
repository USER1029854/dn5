# External dependencies (verified, canonical)

Downstream contracts the XHL vaults reach (only via `ConfigHub`, never hardcoded). All verified
source; integrity confirmed in `../../integrity/checks.md`.

| Dir | Address | Notes |
|---|---|---|
| `USDT/` | `0x55d398326f99059ff775485246999027b3197955` | BSC-USDT (BEP20USDT), 18 decimals. The system's `payToken`. |
| `PancakeRouterV2/` | `0x10ed43c718714eb63d5aa57b78b54704e256024e` | Canonical PancakeRouter v2. `swapExactTokensForTokens` + `addLiquidity` + `getAmountsIn` used by the vaults. |
| `PancakeFactoryV2/` | `0xca143ce32fe78f1f7019d7d551a6402fc5350c73` | Canonical PancakeFactory v2. |
| `PancakePairV2_SFOX_USDT/` | `0x59de8635e5edcd0cd55ca9d6e8d05a064d79af5f` | Main liquidity venue. Byte-identical to canonical Pancake pair. |
| `PancakePairV2_FOX_USDT/` | `0x2ca0e10b5b0fabbb322b8eea98eaaff1bb74a063` | FOX liquidity. Byte-identical to canonical Pancake pair. |

None of these reach anything bespoke; the trust graph terminates here.
