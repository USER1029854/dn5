# ConfigHub live map — 0xe4f4b3fadecbcca62d30d0035d0dd50309c412a2 (R3)

The single registry every component reads. Storage slots resolved on-chain; getter names from ABI extraction.

| slot | getter | value | role |
|---|---|---|---|
| 0 | `owner()` | `0xc2c34babed71f16b22666c44be92fd58db154b98` | deployer EOA — owns ConfigHub + all components |
| 1 | `signer()` | `0xdfccce35b6f646ab6f39cc97623296e61a4af974` | **backend EIP-712 signer** (EOA, nonce ~2967) authorizing redeem/withdraw |
| 2 | `admin()` | `0x3d96a600634dfd36192c5ef7a089920cba880a6e` | **admin EOA** — `withdrawToken`/`setRatio` on every vault (drain power) |
| 4 | `depositVault()` | `0x0f45ec481ea015f67b7fd97286466f20d82bc982` | DepositVault (n59) |
| 5 | `withdrawVault()` | `0x482b9d04587c77e1d6dc00ff6a3a07830a24e3e5` | WithdrawVault (n60) |
| 7 | `settlementVault()` | `0x713b5b975d21fc8c182a1cf37daf42709e1ac727` | SettlementVault (n61) |
| 8 | `sfoxToken()` (c24c6228) | `0x0660ba5aed1b279058b904b190c7186c70cef8a5` | SFOX (verified) |
| 9 | `foxToken()` | `0x5d4f0ce82b04aa42bd4cbc2d4e0d05017592e21e` | FOX (verified) |
| 10 | `dexRouter()` | `0x10ed43c718714eb63d5aa57b78b54704e256024e` | PancakeRouter v2 (canonical) |
| 11 | `sfoxUsdtPair()` | `0x59de8635e5edcd0cd55ca9d6e8d05a064d79af5f` | SFOX/USDT Pancake pair |
| 12 | `payToken()` | `0x55d398326f99059ff775485246999027b3197955` | BSC-USDT (verified) |
| — | `stakingVault()` | `0x0` | unset |

All setters (`setSigner`, `setOperator`, `setAll`, per-slot setters) are **owner-only** (verified by simulation → `OwnableUnauthorizedAccount`).
`isOperator(deployer)=true`, `isOperator(signer)=true`, `isOperator(admin)=false`.

## Component parameters (SettlementVault)
- `ratioA` (slot 3d5e95f2) = **63**
- `ratioB` (slot b17da163) = **7**
- `param30` (slot 6666c146) = **30**
  (set via admin-only `setRatio`, constrained `a+b ≤ 100`; exact meaning fee/split — see decompiled.)
