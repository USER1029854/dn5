# Authority & configuration state (live snapshot)

## Roles
- **owner** (all ConfigHub setters, component setConfig) = `0xc2c34b…154b98` (deployer EOA)
- **admin** = `0x3d96a600…` — gates `withdrawToken` (drain) + `setRatio` on every vault/pool
- **signer** = `0xdfccce35…` (nonce ~2967) — ECDSA authorizer for redeem/withdraw vouchers
- **operator(s)** — gate `executeLp`; membership by mapping (below)

### isOperator()
- `config.isOperator(deployer_owner)` = True
- `config.isOperator(admin)` = False
- `config.isOperator(signer)` = True

## SettlementVault ratio/params (slots)
- `vault.ratioA(3d5e95f2)` = 63
- `vault.ratioB(b17da163)` = 7
- `vault.param(6666c146)` = 30

## Current token custody & standing approvals (what an admin `withdrawToken` could pull now)
| component | USDT | FOX | SFOX | LP(sfox) | SFOX→router allow | USDT→router allow |
|---|---|---|---|---|---|---|
| DepositVault | 3,491.11 | 0.00 | 36.11 | 130,206.4487 | 0 | 0 |
| SettlementVault | 19.37 | 0.00 | 2,000,000.00 | 0.0000 | 0 | 0 |
| WithdrawVault | 1,996.83 | 0.00 | 0.00 | 0.0000 | 0 | 0 |
| MiningPool | 0.00 | 900,000,000.00 | 0.00 | 0.0000 | 0 | 0 |
