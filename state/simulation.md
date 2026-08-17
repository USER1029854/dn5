# Simulation — unprivileged caller (0x…deadbeef) against current chain state

Each state-changing entrypoint called from an arbitrary EOA via eth_call. REVERT = guard present; the reason names the guard.


## DepositVault 0x0f45ec
- `deposit(1)` → **REVERT** — BEP20: transfer amount exceeds balance
- `executeLp/c10fee38(1,1,1)` → **REVERT** — Not operator
- `withdrawToken/01e33667` → **REVERT** — Not admin
- `setConfig/20e3dbd4` → **REVERT** — execution reverted: 0x118cdaa700000000000000000000000000000000000000000000000000000000dead

## SettlementVault 0x713b5b
- `redeem/960a60a9(1,1,1,far,sig)` → **REVERT** — execution reverted: 0xf645eedf
- `redeem/62de52a8(1,1,1,far,sig)` → **REVERT** — execution reverted: 0xf645eedf
- `setRatio/fcedffd7(10,10)` → **REVERT** — Not admin
- `withdrawToken/01e33667` → **REVERT** — Not admin

## WithdrawVault 0x482b9d
- `signedWithdraw/fe55892d(1,1,far,sig@0x80)` → **REVERT** — Already withdrawn EN
- `abe73ef5(1)` → **REVERT** — BEP20: transfer amount exceeds balance

## ConfigHub 0xe4f4b3
- `setSigner?/6f96e99c` → **REVERT** — execution reverted: 0x118cdaa700000000000000000000000000000000000000000000000000000000dead
- `batchSet/ec61e275` → **REVERT** — execution reverted: 0x118cdaa700000000000000000000000000000000000000000000000000000000dead
- `setOperator/558a7297(x,true)` → **REVERT** — execution reverted: 0x118cdaa700000000000000000000000000000000000000000000000000000000dead

## MiningPool 0xc46c53
- `withdrawToken/01e33667` → **REVERT** — Not admin
