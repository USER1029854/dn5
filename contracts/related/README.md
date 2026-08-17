# Related contracts — post-R3 "Late" components (in the value path)

Three contracts the deployer added *after* the R3 core (nonces 106/109/110). All read the same
`ConfigHub` (`0xe4f4b3…`), are owned by the deployer `0xc2c34b…`, carry their own EIP-712
domains, and expose a token-move function `e5711e8b(address,address,uint256)`. They are decompiled
here (`Late_*/decompiled/`); their exact newer logic is only partly pinned — see `UNRESOLVED.md` §3.

| Dir | Address | What it is (recovered) |
|---|---|---|
| `Late_0x91f3b1` | `0x91f3b1962481724b1b52ca05898c7846b804011c` (n109) | **Multi-voucher settlement router.** `326d62af(uint256×6, bytes, bytes, bytes)` — takes **three** signatures and holds `setSettlementVault`/`settlementVault()`; drives the SettlementVault. |
| `Late_0xef3fef` | `0xef3fefb5ba075c23e04b90812a926a5344c056ed` (n110) | Superset of n109 (`326d62af` + `25cdb5b5`, both with three signature blobs). Latest router. |
| `Late_0x402f77` | `0x402f771ece7479839224e8ad5fdd87f972a43893` (n106) | Standalone EIP-712 signed component; `35f532b1(uint8,uint256×4,bytes)`; holds ~13.7 FOX. |

**Why they're in scope:** n109/n110 can invoke the SettlementVault (the contract that holds the
2,000,000 SFOX reserve), so their signature-aggregation logic is part of the settlement attack
surface. If their three-signature scheme accepts vouchers under weaker conditions than the single
-signer vault, they could widen the path to the reserve. Flagged for the audit in `UNRESOLVED.md`.
