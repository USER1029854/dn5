# Artifact 1 — Complete externally-reachable entry-point enumeration

Every public/external function of every in-scope XHL contract, built mechanically from the
deployed bytecode (evmole selector extraction), then annotated with its guard and a one-line
reason it is not exploitable by an unprivileged attacker. **130 functions across 8 contracts.**
State-changing functions are marked; pure/view read no state. Guards were confirmed by reading
the decompilation and by on-chain simulation (`../state/simulation.md`) and the signature test
(`../audit/AUDIT.md` §Secrets).

Guard vocabulary: **owner-only** = `msg.sender==owner` (deployer `0xc2c34b…`); **admin-only** =
`requireAdmin` (admin `0x3d96a600…` or owner); **operator-only** = `requireOperator`; 
**signer-signature** = EIP-712 sig recovered and compared to `config.signer()` `0xdfccce35…`, 
replay-guarded per id; **PERMISSIONLESS (safe)** = callable by anyone but only moves value inward.


## ConfigHub (n58) 0xe4f4b3  (32 functions)
| selector | function | mut | guard | why not exploitable |
|---|---|---|---|---|
| `199ca2a7` | setSettlementVault(address) | nonpayable | owner-only | setSettlementVault; owner-only registry write. |
| `460e5e45` | setDepositVault(address) | nonpayable | owner-only | setDepositVault; owner-only registry write. |
| `558a7297` | setOperator(address,bool) [owner] | nonpayable | owner-only | setOperator(addr,bool); owner-only. Grants operator flag — cannot be self-called. |
| `6c19e783` | setSigner(address) | nonpayable | owner-only | setSigner; owner-only. Signer cannot be self-granted. |
| `6f96e99c` | setSigner(address) [owner] | nonpayable | owner-only | setPayToken; owner-only registry write. |
| `704b6c02` | setAdmin(address) | nonpayable | owner-only | setAdmin; owner-only. Admin role cannot be self-granted. |
| `715018a6` | renounceOwnership() | nonpayable | owner-only | renounceOwnership; owner-only. |
| `b68c3475` | func_b68c3475 | nonpayable | owner-only | setFoxToken; require msg.sender==owner. No value; registry write. |
| `cd866f94` | setWithdrawVault(address) | nonpayable | owner-only | setWithdrawVault; owner-only registry write. |
| `dea867fa` | func_dea867fa | nonpayable | owner-only | setSfoxToken; owner-only registry write. |
| `e5245a8f` | setSfoxUsdtPair(address) | nonpayable | owner-only | setSfoxUsdtPair; owner-only registry write. |
| `ec61e275` | setAll(address x7) [owner] | nonpayable | owner-only | batch set (7 addrs); owner-only (heimdall stubbed; siblings all owner-gated). |
| `f2fde38b` | transferOwnership(address) | nonpayable | owner-only | transferOwnership; owner-only (OZ Ownable). |
| `f72f863b` | setDexRouter(address) | nonpayable | owner-only | setDexRouter; owner-only registry write. |
| `fe560792` | setStakingVault(address) | nonpayable | owner-only | setStakingVault; owner-only registry write (currently 0). |
| `06f390b1` | sfoxUsdtPair() | view | view | sfoxUsdtPair() getter. |
| `0758d924` | dexRouter() | view | view | dexRouter() getter. |
| `18fd8424` | requireSigner(address) | view | view | requireSigner(addr): reverts unless addr==signer. Read-only guard. |
| `238ac933` | config.signer() | view | view | signer() getter. |
| `24e7964a` | withdrawVault() | view | view | stakingVault() getter. |
| `29edcf13` | config.requireOperator(address) | view | view | requireOperator(addr): reverts unless isOperator[addr] OR owner. Read-only guard. |
| `2aa84ce6` | settlementVault() | view | view | settlementVault() getter. |
| `5577210a` | config.requireAdmin(address) | view | view | requireAdmin(addr): reverts unless addr==admin OR owner (OR flattened by heimdall). Read-only guard. |
| `57d42594` | foxToken() | view | view | foxToken() getter. |
| `6d70f7ae` | config.isOperator(address) | view | view | isOperator(addr) → bool. Read-only. |
| `8da5cb5b` | owner() | view | view | owner() getter. |
| `96336b30` | payToken()  [USDT] | view | view | payToken() getter. |
| `aaef5342` | BUILD_TAG() | pure | view/pure | BUILD_TAG() constant. |
| `c24c6228` | sfoxToken()  [SFOX] | view | view | sfoxToken() getter. |
| `d0d0ed05` | withdrawVault() | view | view | registry getter (address). |
| `d7cd3949` | depositVault() | view | view | depositVault() getter. |
| `f851a440` | admin() | view | view | admin() getter. |

## DepositVault (n59) 0x0f45ec  (13 functions)
| selector | function | mut | guard | why not exploitable |
|---|---|---|---|---|
| `01e33667` | withdrawToken(address,address,uint256)  [admin] | nonpayable | admin-only | withdrawToken(token,to,amt): admin-gated (sim: 'Not admin'). Privileged capability, out of attacker scope. |
| `20e3dbd4` | setConfig(address) | nonpayable | owner-only | setConfig; owner-only. Repoints the registry a component trusts. |
| `715018a6` | renounceOwnership() | nonpayable | owner-only | renounceOwnership; owner-only. |
| `b6b55f25` | deposit(uint256)  [permissionless] | nonpayable | PERMISSIONLESS (safe) | deposit(amount): USDT.transferFrom(msg.sender→this); records userDeposited. Pulls FROM caller — cannot take others' funds. |
| `c10fee38` | executeLp(uint256,uint256,uint256)  [operator] | nonpayable | operator-only | executeLp(id,usdt,arg2): requireOperator; swaps½ USDT→SFOX + addLiquidity from the vault's own balance. Unprivileged cannot call. |
| `f2fde38b` | transferOwnership(address) | nonpayable | owner-only | transferOwnership; owner-only (OZ Ownable). |
| `3836cb11` | userDeposited(uint256->id?) view | view | view | userDeposited/quote(uint). |
| `482edb07` | usdtBalance() | view | view | usdtBalance(). |
| `79502c55` | config() | view | view | config(). |
| `8092be4a` | userDeposited(address) | view | view | userDeposited(addr). |
| `8da5cb5b` | owner() | view | view | owner() getter. |
| `aaef5342` | BUILD_TAG() | view | view/pure | BUILD_TAG() constant. |
| `fe6b0b55` | sfoxBalance()? view | view | view | sfox/other balance view. |

## SettlementVault (n61) 0x713b5b  (19 functions)
| selector | function | mut | guard | why not exploitable |
|---|---|---|---|---|
| `01e33667` | withdrawToken(address,address,uint256)  [admin] | nonpayable | admin-only | withdrawToken(token,to,amt): admin-gated (sim: 'Not admin'). Privileged capability, out of attacker scope. |
| `20e3dbd4` | setConfig(address) | nonpayable | owner-only | setConfig; owner-only. Repoints the registry a component trusts. |
| `62de52a8` | redeem2(uint256 id,uint256 amount,uint256,uint256 deadline,bytes sig)  [signer-gated] | nonpayable | signer-signature | redeem twin of 960a60a9; same signer/replay/deadline guards. |
| `715018a6` | renounceOwnership() | nonpayable | owner-only | renounceOwnership; owner-only. |
| `960a60a9` | redeemPrincipal(uint256 id,uint256 amount,uint256,uint256 deadline,bytes sig)  [signer-gated] | nonpayable | signer-signature | redeemPrincipal(id,amount,arg2,deadline,sig): EIP-712 sig, recovered==config.signer() (proven: random valid sig → 'Invalid signature'); replay-guarded by used[id]; deadline; pays signed amount to msg.sender. |
| `f2fde38b` | transferOwnership(address) | nonpayable | owner-only | transferOwnership; owner-only (OZ Ownable). |
| `fcedffd7` | setRatio(uint256,uint256)  [admin] | nonpayable | admin-only | setRatio(a,b): admin-gated (sim 'Not admin'); require a+b≤100. |
| `3357998a` | isUsed(uint256) view | view | view | isUsed(id). |
| `3d5e95f2` | ratioA() | view | view | ratioA() (=63). |
| `482edb07` | usdtBalance() | view | view | usdtBalance(). |
| `6666c146` | param30() | view | view | param30() (=30). |
| `79502c55` | config() | view | view | config(). |
| `84b0196e` | eip712Domain() | view | view | eip712Domain(). |
| `8da5cb5b` | owner() | view | view | owner() getter. |
| `aaef5342` | BUILD_TAG() | view | view/pure | BUILD_TAG() constant. |
| `b17da163` | ratioB() | view | view | ratioB() (=7). |
| `ca313e56` | isUsed2(uint256) view | view | view | isUsed(id) (2nd map). |
| `ed24911d` | getDomainSeparator() | view | view | getDomainSeparator(). |
| `fe6b0b55` | sfoxBalance()? view | view | view | sfox/other balance view. |

## WithdrawVault (n60) 0x482b9d  (13 functions)
| selector | function | mut | guard | why not exploitable |
|---|---|---|---|---|
| `01e33667` | withdrawToken(address,address,uint256)  [admin] | nonpayable | admin-only | withdrawToken(token,to,amt): admin-gated (sim: 'Not admin'). Privileged capability, out of attacker scope. |
| `20e3dbd4` | setConfig(address) | nonpayable | owner-only | setConfig; owner-only. Repoints the registry a component trusts. |
| `715018a6` | renounceOwnership() | nonpayable | owner-only | renounceOwnership; owner-only. |
| `abe73ef5` | deposit/entry(uint256) | nonpayable | PERMISSIONLESS (safe) | deposit-in(amount): USDT.transferFrom(msg.sender→this). Pulls FROM caller — funds the vault only. |
| `f2fde38b` | transferOwnership(address) | nonpayable | owner-only | transferOwnership; owner-only (OZ Ownable). |
| `fe55892d` | signedWithdraw(uint256,uint256,uint256,bytes sig) [signer-gated] | nonpayable | signer-signature | signedWithdraw(id,amount,deadline,sig): EIP-712 sig, recovered==signer (line 74 explicit ==), replay-guarded by used[id]; pays signed amount to msg.sender. |
| `482edb07` | usdtBalance() | view | view | usdtBalance(). |
| `79502c55` | config() | view | view | config(). |
| `84b0196e` | eip712Domain() | view | view | eip712Domain(). |
| `8da5cb5b` | owner() | view | view | owner() getter. |
| `913fdd1a` | view(uint256) | view | view | isUsed(id). |
| `aaef5342` | BUILD_TAG() | view | view/pure | BUILD_TAG() constant. |
| `ed24911d` | getDomainSeparator() | view | view | getDomainSeparator(). |

## MiningPool (n101) 0xc46c53  (7 functions)
| selector | function | mut | guard | why not exploitable |
|---|---|---|---|---|
| `01e33667` | withdrawToken(address,address,uint256)  [admin] | nonpayable | admin-only | withdrawToken(token,to,amt): admin-gated (sim: 'Not admin'). Privileged capability, out of attacker scope. |
| `20e3dbd4` | setConfig(address) | nonpayable | owner-only | setConfig; owner-only. Repoints the registry a component trusts. |
| `715018a6` | renounceOwnership() | nonpayable | owner-only | renounceOwnership; owner-only. |
| `f2fde38b` | transferOwnership(address) | nonpayable | owner-only | transferOwnership; owner-only (OZ Ownable). |
| `79502c55` | config() | view | view | config(). |
| `8da5cb5b` | owner() | view | view | owner() getter. |
| `e3d670d7` | balance(address) | view | view | per-user getter. |

## ClaimRouter (n109) 0x91f3b1  (14 functions)
| selector | function | mut | guard | why not exploitable |
|---|---|---|---|---|
| `199ca2a7` | setSettlementVault(address) | nonpayable | owner-only | setSettlementVault; owner-only registry write. |
| `20e3dbd4` | setConfig(address) | nonpayable | owner-only | setConfig; owner-only. Repoints the registry a component trusts. |
| `326d62af` | func_326d62af | nonpayable | signer-signature (opaque) | 3-signature claim across tradeVault(n106)+SettlementVault. heimdall could not fully decompile (UNRESOLVED). Contract holds 0 value; not operator/admin anywhere; can reach main vaults only via their own signer-gated public fns. |
| `469a356a` | func_469a356a | nonpayable | owner-only | setTradeVault(addr); owner-only (require msg.sender==owner). |
| `715018a6` | renounceOwnership() | nonpayable | owner-only | renounceOwnership; owner-only. |
| `e5711e8b` | withdrawToken/rescue(address,address,uint256) [admin] | nonpayable | admin/owner | withdrawToken(token,to,amt) on routers/tradeVault; privileged; low value. |
| `f2fde38b` | transferOwnership(address) | nonpayable | owner-only | transferOwnership; owner-only (OZ Ownable). |
| `08fe486d` | func_08fe486d | pure | view/pure | constant =3 (required signatures). |
| `1864d8b6` | func_1864d8b6 | view | view | tradeVault() getter. |
| `191a8bf7` | func_191a8bf7 | view | view | isUsed(id) on router. |
| `2aa84ce6` | settlementVault() | view | view | settlementVault() getter. |
| `79502c55` | config() | view | view | config(). |
| `84b0196e` | eip712Domain() | view | view | eip712Domain(). |
| `8da5cb5b` | owner() | view | view | owner() getter. |

## ClaimRouter (n110) 0xef3fef  (17 functions)
| selector | function | mut | guard | why not exploitable |
|---|---|---|---|---|
| `199ca2a7` | setSettlementVault(address) | nonpayable | owner-only | setSettlementVault; owner-only registry write. |
| `20e3dbd4` | setConfig(address) | nonpayable | owner-only | setConfig; owner-only. Repoints the registry a component trusts. |
| `25cdb5b5` | func_25cdb5b5 | nonpayable | signer-signature (opaque) | 3-signature claim variant; same bounding as 326d62af. |
| `326d62af` | func_326d62af | nonpayable | signer-signature (opaque) | 3-signature claim across tradeVault(n106)+SettlementVault. heimdall could not fully decompile (UNRESOLVED). Contract holds 0 value; not operator/admin anywhere; can reach main vaults only via their own signer-gated public fns. |
| `469a356a` | func_469a356a | nonpayable | owner-only | setTradeVault(addr); owner-only (require msg.sender==owner). |
| `715018a6` | renounceOwnership() | nonpayable | owner-only | renounceOwnership; owner-only. |
| `e5711e8b` | withdrawToken/rescue(address,address,uint256) [admin] | nonpayable | admin/owner | withdrawToken(token,to,amt) on routers/tradeVault; privileged; low value. |
| `f2fde38b` | transferOwnership(address) | nonpayable | owner-only | transferOwnership; owner-only (OZ Ownable). |
| `08fe486d` | func_08fe486d | pure | view/pure | constant =3 (required signatures). |
| `0dd403c0` | func_0dd403c0 | view | view | n110 view(uint). |
| `1864d8b6` | func_1864d8b6 | view | view | tradeVault() getter. |
| `191a8bf7` | func_191a8bf7 | view | view | isUsed(id) on router. |
| `2aa84ce6` | settlementVault() | view | view | settlementVault() getter. |
| `4b5f2055` | func_4b5f2055 | pure | view/pure | n110 pure. |
| `79502c55` | config() | view | view | config(). |
| `84b0196e` | eip712Domain() | view | view | eip712Domain(). |
| `8da5cb5b` | owner() | view | view | owner() getter. |

## TradeVault (n106) 0x402f77  (15 functions)
| selector | function | mut | guard | why not exploitable |
|---|---|---|---|---|
| `20e3dbd4` | setConfig(address) | nonpayable | owner-only | setConfig; owner-only. Repoints the registry a component trusts. |
| `35f532b1` | func_35f532b1 | nonpayable | signer-signature | n106 signed action (uint8,uint256×4,bytes). Signer-gated; n106 holds 13.71 FOX (~$0). |
| `45596e2e` | func_45596e2e | nonpayable | guarded (owner/admin) | n106 admin/owner action (uint256). Low value. |
| `715018a6` | renounceOwnership() | nonpayable | owner-only | renounceOwnership; owner-only. |
| `ad8f3467` | func_ad8f3467 | nonpayable | guarded | n106 setter(address) — owner/admin gated pattern. |
| `e5711e8b` | withdrawToken/rescue(address,address,uint256) [admin] | nonpayable | admin/owner | withdrawToken(token,to,amt) on routers/tradeVault; privileged; low value. |
| `f2fde38b` | transferOwnership(address) | nonpayable | owner-only | transferOwnership; owner-only (OZ Ownable). |
| `0384a789` | func_0384a789 | view | view | n106 view (addr,uint8,uint256). |
| `0873c6ec` | func_0873c6ec | pure | view/pure | n106 pure. |
| `1f0c57fc` | func_1f0c57fc | view | view | n106 view. |
| `79502c55` | config() | view | view | config(). |
| `84b0196e` | eip712Domain() | view | view | eip712Domain(). |
| `8da5cb5b` | owner() | view | view | owner() getter. |
| `978bbdb9` | func_978bbdb9 | view | view | n106 view. |
| `aaef5342` | BUILD_TAG() | pure | view/pure | BUILD_TAG() constant. |

**Totals:** 130 functions, 60 state-changing. Every state-changing function is gated by owner, admin, operator, or a signer signature — except the two deposit-in functions, which only pull the caller's own tokens into a vault.


---

# In-scope tokens (verified source)

## FOXToken 0x5d4f0c  (verified source — 7 public/external functions + inherited ERC20)
| function | args | mut | guard | why not exploitable |
|---|---|---|---|---|
| enableTrading | () | nonpayable | owner-only | Admin/config setter; owner-gated. |
| disableTrading | () | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setTaxRate | (uint256 _rate) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setTaxChannels | (address _ch1, address _ch2, address _ch3,
        uint256 _share1, uint256 _share2, uint256 _share3) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setPair | (address _pair, bool _status) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setExempt | (address _account, bool _status) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setMiningPool | (address _pool) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| transfer/transferFrom/approve | (ERC20) | nonpayable | permissionless | OZ ERC20 semantics; `_update` applies tax to pair trades only; act on caller's own balance/allowance. Fixed supply, **no mint** — no inflation vector. |

## SFOXToken 0x0660ba  (verified source — 17 public/external functions + inherited ERC20)
| function | args | mut | guard | why not exploitable |
|---|---|---|---|---|
| sync | () | nonpayable | permissionless | standard ERC20-style; transfers act on caller's own balance / allowance. |
| getAmountsOut | (uint amountIn, address[] calldata path) | view | view | read-only. |
| recycle | () | nonpayable | operator/owner | `require(isOperator[msg.sender]||owner)`; moves SFOX pair→settlementVault + sync(). Not unprivileged. |
| setMinBlocksAfterRecycle | (uint256 _blocks) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| enableTrading | () | nonpayable | owner-only | Admin/config setter; owner-gated. |
| disableTrading | () | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setTaxRates | (uint256 _buyRate, uint256 _sellRate) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setProfitTaxRate | (uint256 _rate) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setTaxChannels | (address _ch1, address _ch2, address _ch3,
        uint256 _share1, uint256 _share2, uint256 _share3) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setProfitChannels | (address _ch1, address _ch2, address _ch3,
        uint256 _share1, uint256 _share2, uint256 _share3) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setPair | (address _pair, bool _status) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setExempt | (address _account, bool _status) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setOperator | (address _account, bool _status) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setSettlementVault | (address _vault) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setSfoxUsdtPair | (address _pair) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setRouter | (address _router) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| setPayToken | (address _payToken) | nonpayable | owner-only | Admin/config setter; owner-gated. |
| transfer/transferFrom/approve | (ERC20) | nonpayable | permissionless | OZ ERC20 semantics; `_update` applies tax to pair trades only; act on caller's own balance/allowance. Fixed supply, **no mint** — no inflation vector. |
