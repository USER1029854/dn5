# XHL / FOX·SFOX — audit source bundle (BNB Chain)

This repository is a self-contained, audit-ready snapshot of the **XHL** deposit/settlement
system on BNB Chain (chain-id 56), assembled from a discovery step that flagged the
`DepositVault` (a.k.a. the "zapper") `0x0f45ec481ea015f67b7fd97286466f20d82bc982` and the
`SettlementVault` `0x713b5b975d21fc8c182a1cf37daf42709e1ac727` as swap-then-add convenience
layers to investigate.

Every contract reachable from those two — in **both** directions of the trust graph — is here
as **verified source** where the deployer verified it, and as **recovered behavior**
(decompilation + extracted constants + on-chain simulation) where they did not. The live
authority and configuration state is captured next to the code. What genuinely could not be
resolved is listed, loudly, in [`UNRESOLVED.md`](UNRESOLVED.md).

> Scope note: this bundle does **not** judge exploitability. It makes sure nothing that bears
> on the target's security is unread, unrecovered, or unnamed.

---

## 1. What the system is

XHL is a **backend-driven vault system**, not an autonomous DeFi protocol. Users deposit USDT;
an off-chain backend tracks balances and **signs EIP-712 vouchers**; users redeem/withdraw by
presenting those signed vouchers on-chain. A single **ConfigHub** registry wires every
component together and holds the roles.

```
        user USDT                      backend (off-chain)
           │                        signer EOA 0xdfccce35  ── signs vouchers
           ▼                                   │
   ┌──────────────┐  operator: executeLp       │  EIP-712 sig
   │ DepositVault │ ── swap½ USDT→SFOX ──►  Pancake SFOX/USDT pair
   │   (n59)      │ ── addLiquidity ──►  holds ~130k LP
   └──────────────┘                             │
   ┌──────────────┐                             ▼
   │SettlementVault│ ◄── redeemPrincipal(id,amount,deadline, SIG) ── user
   │   (n61)      │ ── SFOX(2,000,000 reserve) → USDT → pays user
   └──────────────┘
   ┌──────────────┐
   │ WithdrawVault│ ◄── signedWithdraw(...,SIG) ── user
   │   (n60)      │
   └──────────────┘
   ┌──────────────┐   registry + roles (owner / admin / signer / operators)
   │  ConfigHub   │ ◄── every component reads this for all addresses
   │   (n58)      │
   └──────────────┘
   MiningPool (n101) holds 900,000,000 FOX (the "mining" allocation)
   Late routers (n106/109/110) — newer signed components that call SettlementVault
```

The original **read-then-move** concern (mint a payout from a pre-swap spot price, then move
the price) is **not present on-chain in R3**: `DepositVault.deposit()` merely records
`userDeposited[sender] += amount`, and value accounting happens **off-chain**, enforced by the
signer's signature at redemption. The real attack surface is therefore the **signer key**, the
**admin's `withdrawToken`**, the **owner's power to rewire ConfigHub**, and the **operator's**
`executeLp` swap. See [`state/authority.md`](state/authority.md).

---

## 2. Address book — roles, status, and where in this repo

All contracts were deployed by EOA `0xc2c34babed71f16b22666c44be92fd58db154b98` (the `owner`).
They were located deterministically from that EOA's CREATE nonces (see `evidence/addressbook.json`);
"n#" below is the deployer nonce. Build tags read on-chain confirm identity, e.g.
`XHL_MAINNET_20260421_SETTLEMENTVAULT_R3`.

### Target system (R3, live)

| Contract | Address | Role | Code in repo |
|---|---|---|---|
| **ConfigHub** (n58) | `0xe4f4b3fadecbcca62d30d0035d0dd50309c412a2` | Registry + access control (owner/admin/signer/operators) | `contracts/target/ConfigHub_0xe4f4b3/` — **recovered** |
| **DepositVault** (n59) | `0x0f45ec481ea015f67b7fd97286466f20d82bc982` | User USDT intake; operator `executeLp` swaps½→SFOX + addLiquidity; **holds ~130k SFOX/USDT LP** | `contracts/target/DepositVault_0x0f45ec/` — **recovered** |
| **SettlementVault** (n61) | `0x713b5b975d21fc8c182a1cf37daf42709e1ac727` | Signer-gated `redeemPrincipal`; SFOX→USDT to pay redeemer; **holds 2,000,000 SFOX reserve** | `contracts/target/SettlementVault_0x713b5b/` — **recovered** |
| **WithdrawVault** (n60) | `0x482b9d04587c77e1d6dc00ff6a3a07830a24e3e5` | Signer-gated `signedWithdraw`; holds USDT | `contracts/target/WithdrawVault_0x482b9d/` — **recovered** |
| **MiningPool** (n101) | `0xc46c53164b25a6876f4f8a854a7869db76f63b45` | Holds **900,000,000 FOX** (mining allocation); admin `withdrawToken` | `contracts/target/MiningPool_0xc46c53/` — **recovered** |
| **FOX token** (n63) | `0x5d4f0ce82b04aa42bd4cbc2d4e0d05017592e21e` | Fixed-supply 1e9 tax token (3%); no mint | `contracts/target/FOXToken/` — **verified source** |
| **SFOX token** (n62) | `0x0660ba5aed1b279058b904b190c7186c70cef8a5` | Fixed-supply 13.1M tax token; profit-tax uses spot `getAmountsOut`; `recycle()` | `contracts/target/SFOXToken/` — **verified source** |

### Upstream authorities (EOAs — off-chain trust)

| Address | Role | Evidence |
|---|---|---|
| `0xc2c34babed71f16b22666c44be92fd58db154b98` | **owner** — deploys everything, sets ConfigHub (signer, admin, operators, every address), `setConfig` on each component | simulation: all setters revert `OwnableUnauthorizedAccount` for others |
| `0xdfccce35b6f646ab6f39cc97623296e61a4af974` | **signer** — ECDSA authorizer for every redeem/withdraw voucher; **also an operator** | `ConfigHub.signer()`; redeem reaches `ECDSAInvalidSignature` |
| `0x3d96a600634dfd36192c5ef7a089920cba880a6e` | **admin** — `withdrawToken` (drain any token from any vault) + `setRatio` | simulation: `withdrawToken`/`setRatio` revert `"Not admin"` for others |

### Downstream dependencies (external, verified)

| Contract | Address | In repo |
|---|---|---|
| BSC-USDT (payToken) | `0x55d398326f99059ff775485246999027b3197955` | `contracts/external/USDT/` |
| PancakeRouter v2 | `0x10ed43c718714eb63d5aa57b78b54704e256024e` | `contracts/external/PancakeRouterV2/` |
| PancakeFactory v2 | `0xca143ce32fe78f1f7019d7d551a6402fc5350c73` | `contracts/external/PancakeFactoryV2/` |
| SFOX/USDT pair | `0x59de8635e5edcd0cd55ca9d6e8d05a064d79af5f` | `contracts/external/PancakePairV2_SFOX_USDT/` |
| FOX/USDT pair | `0x2ca0e10b5b0fabbb322b8eea98eaaff1bb74a063` | `contracts/external/PancakePairV2_FOX_USDT/` |

### Related, in the value path but not core (recovered)

| Contract | Address | Note |
|---|---|---|
| Late router (n109) | `0x91f3b1962481724b1b52ca05898c7846b804011c` | Multi-voucher router — `326d62af(uint256×6, bytes,bytes,bytes)`; calls SettlementVault | `contracts/related/Late_0x91f3b1/` |
| Late router (n110) | `0xef3fefb5ba075c23e04b90812a926a5344c056ed` | As n109, superset of functions | `contracts/related/Late_0xef3fef/` |
| Late signed comp (n106) | `0x402f771ece7479839224e8ad5fdd87f972a43893` | Standalone EIP-712 component; holds 13.7 FOX | `contracts/related/Late_0x402f77/` |

### Prior revisions (superseded, empty) — bytecode saved

R1 (n0–n5) and R2 (n31–n36) are byte-different (BUILD_TAG differs) but logic-equivalent
redeployments of the same components; they hold no funds now. See
[`contracts/prior_revisions/`](contracts/prior_revisions/).

---

## 3. Trust graph, resolved both ways

**Downstream (what the target leans on).** Every address the vaults touch is read from
**ConfigHub** at call time (not hardcoded — confirmed by constants extraction: the vaults
embed *no* real addresses). ConfigHub → { FOX, SFOX, USDT, PancakeRouter, SFOX/USDT pair,
DepositVault, SettlementVault, WithdrawVault, signer, admin, owner }. Router → Factory → pairs.
The graph stops there; the pairs and tokens reach nothing bespoke. Full live wiring:
[`state/config.md`](state/config.md).

**Upstream (what has power over the target).** The three EOAs above. In addition, because the
`owner` can call `ConfigHub.setSigner`/`setAll`/`setOperator` and each component's `setConfig`,
**the owner can retroactively point any component at a new signer/registry** — i.e. redirect
the entire system. The `admin` can withdraw every token the vaults hold *today*
(~130k LP + 2,000,000 SFOX + 900,000,000 FOX + USDT — [`state/authority.md`](state/authority.md)).
These powers are the dominant risk and exist independently of any bug in the vault logic.

**Off-chain.** The `signer` and the `operator` are off-chain actors whose decisions the chain
cannot check. They are documented as first-class trust components in
[`state/off_chain.md`](state/off_chain.md).

---

## 4. How to read this repo

```
contracts/
  target/        the XHL R3 system
    <Role>_0x…/
      runtime.hex            raw deployed runtime bytecode
      decompiled/
        decompiled.sol       heimdall-rs decompilation (real recovered logic)
        abi.json             heimdall-recovered ABI
        selector_legend.md   Unresolved_<sel> → human name (apply while reading)
      constants.md           PUSH20 addresses + PUSH32 words (build tag, typehashes, domain sep)
      NOTES.md               plain-English behavior, authority, and caveats
    FOXToken/ SFOXToken/     verified source trees (source/ + meta.json)
  external/                  USDT, Pancake router/factory/pairs (verified)
  related/                   Late_* routers (recovered)
  prior_revisions/           superseded R1/R2 bytecode
audit/
  AUDIT.md                  security audit: model, verdict, secrets check, off-chain boundary
  entry-points.md           Artifact 1 — all 130 entry points, each with guard + non-exploitability
  state-dependency-map.md   Artifact 2 — writes/reads, compositions, repetition & boundary cases
state/
  authority.md   roles, operator membership, current custody & approvals
  config.md      live ConfigHub map + component parameters
  simulation.md  unprivileged-caller results proving each guard
  off_chain.md   the signer/operator/backend trust surface
integrity/checks.md   Pancake/OZ baseline comparisons
evidence/             addressbook, codehashes, extracted functions, selector legend, bytecode
UNRESOLVED.md         everything still opaque, each with the question it leaves open
tools/                pure-python keccak used for CREATE-address + typehash work
```

**Recovery method** (for every unverified contract): (1) `heimdall-rs` decompilation of the
runtime bytecode → `decompiled/decompiled.sol`; (2) embedded-constant extraction →
`constants.md`; (3) on-chain simulation from an unprivileged address → `state/simulation.md`.
Function/So event names were cross-checked with evmole ABI extraction, openchain, and getter
probing (`evidence/selector_legend.md`). Read what was recovered as *recovered*, never as the
authors' source.
