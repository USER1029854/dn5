# DepositVault ("zapper") — `0x0f45ec481ea015f67b7fd97286466f20d82bc982` (n59)

**Status:** unverified → recovered.  **Build tag:** `0x36df071f…` (`…_DEPOSITVAULT_R3`-family).
**Owner:** `0xc2c34b…`.  **Config:** reads `ConfigHub` (0xe4f4b3).
**Currently holds:** ~3,491 USDT · ~36 SFOX · **~130,206 SFOX/USDT LP tokens**.

This is the contract the discovery step flagged as a swap-then-add "zapper". The recovered logic
shows the swap-then-add is **operator-gated and decoupled from user crediting** — it is *not* a
read-then-move mint.

## Functions (recovered — `decompiled/decompiled.sol`)
- **`deposit(uint256 amount)` (`b6b55f25`) — permissionless.** `nonReentrant`; `require amount>0`;
  `USDT.transferFrom(msg.sender, this, amount)`; `userDeposited[msg.sender] += amount`;
  emit `Deposited(sender, amount, total)`; then a hook call into `sfoxToken` (`0f23cbaa`).
  Simulation from a random caller reverts only at the token layer (`transfer amount exceeds
  balance`) → the function itself is open; crediting is just a stored counter.
- **`executeLp(uint256 id, uint256 usdtAmount, uint256 arg2)` (`c10fee38`) — operator-only.**
  `requireOperator(msg.sender)`; one-shot per `id` (`"LP already executed"`); reads
  `payToken`/`sfoxToken`/`dexRouter` from ConfigHub; checks `USDT.balanceOf(this) >= usdtAmount`;
  `approve` router; `swapExactTokensForTokens(usdtAmount/2, …)` USDT→SFOX; `addLiquidity(…)`;
  emit `LpExecuted(id, usdtAmount, …)`. **Check in audit:** the `amountOutMin` passed to the
  swap and the `min` amounts to `addLiquidity` (sandwich exposure); `arg2` is most likely a
  slippage/min parameter.
- **`withdrawToken(address,address,uint256)` (`01e33667`) — admin-only** (simulation `"Not
  admin"`). Moves tokens out; heimdall only stubbed it (see `UNRESOLVED.md` §2). This can remove
  the 130k LP the vault holds.
- `setConfig(address)` (`20e3dbd4`) — owner-only. `userDeposited(address)` (`8092be4a`) view.
  `usdtBalance()`/`fe6b0b55` views. `transfer/renounceOwnership`.

## Trust / risk summary
User USDT enters here and becomes LP held by this contract. The **off-chain ledger** decides
each depositor's redeemable balance; there is no on-chain link from `userDeposited` to a payout
— redemption happens at `SettlementVault` against a backend signature. Admin can withdraw the
LP; operator controls the swap. No spot-price-based minting occurs on-chain.
