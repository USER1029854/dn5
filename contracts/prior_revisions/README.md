# Prior revisions (R1, R2) — superseded, currently empty

The deployer shipped the same component set three times. R3 (nonces 58–63) is the live system
documented under `contracts/target/`. R1 (nonces 0–5) and R2 (nonces 31–36) are earlier
redeployments; on-chain they hold **no funds** and are not referenced by the live `ConfigHub`.

They are byte-**different** from R3 (each embeds its own `BUILD_TAG` constant, and possibly
different wiring) but **logic-equivalent** — same sizes, same function selectors. The recovered
behavior in `contracts/target/*/decompiled/` therefore applies to these as well. Confirmed
identity via on-chain `BUILD_TAG()`, e.g. `Vault_R1_n3` = `XHL_MAINNET_20260421_SETTLEMENTVAULT_R1`.

Runtime bytecode is saved here (`*.hex`) so the cluster is complete; full decompilation was not
repeated because it would duplicate the R3 output. If an audit needs a specific R1/R2 body,
run: `heimdall decompile <file>.hex --include-sol`.

| File | Address | R3 equivalent |
|---|---|---|
| `ConfigHub_R1_n0_…` / `ConfigHub_R2_n31_…` | 0x8fbcbcb5… / 0xd4111ef7… | ConfigHub (n58) |
| `Zapper_R1_n1_…` / `Zapper_R2_n32_…` | 0x7f79b1d4… / 0x73bedec8… | DepositVault (n59) |
| `Comp_R1_n2_…` / `Comp_R2_n33_…` | 0x0b7595a5… / 0xf9d87309… | (5,287-byte helper; R3 twin = Comp/WithdrawVault-family n60) |
| `Vault_R1_n3_…` / `Vault_R2_n34_…` | 0xbdeaa70b… / 0xe9833e69… | SettlementVault (n61) |
