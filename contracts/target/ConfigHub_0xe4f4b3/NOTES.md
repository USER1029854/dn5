# ConfigHub — `0xe4f4b3fadecbcca62d30d0035d0dd50309c412a2` (n58)

**Status:** unverified → recovered (decompiled + storage-read + simulated).
**Build tag:** `BUILD_TAG()` = `0xb99f5fcc…` (`XHL_MAINNET_20260421_CONFIG_R3`-family; preimage not brute-forced).
**Owner:** `0xc2c34b…` (deployer).

## Role
The single source of truth for the whole system. Every vault/pool calls back into this registry
for addresses and for access-control checks. If you control ConfigHub, you control XHL.

## Storage (resolved on-chain — see `../../../state/config.md`)
`owner`(0) · `signer`(1)=`0xdfccce35…` · `admin`(2)=`0x3d96a600…` · `depositVault`(4) ·
`withdrawVault`(5) · `settlementVault`(7) · `sfoxToken`(8) · `foxToken`(9) · `dexRouter`(10) ·
`sfoxUsdtPair`(11) · `payToken`(12=USDT) · `stakingVault`=0 (unset).

## Access control (proven by simulation — `../../../state/simulation.md`)
- **owner-only** setters: `setSigner`, `setOperator(addr,bool)`, `setAll(addr×7)`, and the
  per-field address setters. An unprivileged call returns `OwnableUnauthorizedAccount`.
- **helpers other contracts call:** `requireAdmin(addr)` (`5577210a`), `requireOperator(addr)`
  (`29edcf13`), `isOperator(addr)` (`6d70f7ae`).
- `isOperator`: deployer = true, signer = true, admin = false.

## Why it matters
`owner` can, at any time, repoint `signer`, `admin`, every token/router address, and the
operator set — then every downstream vault will trust the new values on the next call. This is
an unbounded, live re-configuration power over user funds. There is no timelock in the recovered
code.

## Files
`runtime.hex` · `decompiled/decompiled.sol` (+ `selector_legend.md`, `abi.json`) · `constants.md`.
