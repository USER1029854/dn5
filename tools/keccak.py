# Pure-Python Keccak-256 (Ethereum variant, pad 0x01)
def _keccak_f(state):
    RC = [0x0000000000000001,0x0000000000008082,0x800000000000808A,0x8000000080008000,
          0x000000000000808B,0x0000000080000001,0x8000000080008081,0x8000000000008009,
          0x000000000000008A,0x0000000000000088,0x0000000080008009,0x000000008000000A,
          0x000000008000808B,0x800000000000008B,0x8000000000008089,0x8000000000008003,
          0x8000000000008002,0x8000000000000080,0x000000000000800A,0x800000008000000A,
          0x8000000080008081,0x8000000000008080,0x0000000080000001,0x8000000080008008]
    R=[[0,36,3,41,18],[1,44,10,45,2],[62,6,43,15,61],[28,55,25,21,56],[27,20,39,8,14]]
    M=(1<<64)-1
    def rol(x,n): return ((x<<n)|(x>>(64-n)))&M
    A=[[state[5*y+x] for y in range(5)] for x in range(5)]
    for rnd in range(24):
        C=[A[x][0]^A[x][1]^A[x][2]^A[x][3]^A[x][4] for x in range(5)]
        D=[C[(x-1)%5]^rol(C[(x+1)%5],1) for x in range(5)]
        for x in range(5):
            for y in range(5):
                A[x][y]^=D[x]
        B=[[0]*5 for _ in range(5)]
        for x in range(5):
            for y in range(5):
                B[y][(2*x+3*y)%5]=rol(A[x][y],R[x][y])
        for x in range(5):
            for y in range(5):
                A[x][y]=B[x][y]^((~B[(x+1)%5][y])&B[(x+2)%5][y])
        A[0][0]^=RC[rnd]
    return [A[x][y] for y in range(5) for x in range(5)]

def keccak256(data: bytes) -> bytes:
    rate=136  # 1088 bits for 256-bit output
    state=[0]*25
    # absorb
    msg=bytearray(data)
    msg.append(0x01)
    while len(msg)%rate!=0:
        msg.append(0x00)
    msg[-1]^=0x80
    for off in range(0,len(msg),rate):
        block=msg[off:off+rate]
        for i in range(rate//8):
            state[i]^=int.from_bytes(block[i*8:i*8+8],'little')
        state=_keccak_f(state)
    out=b''
    while len(out)<32:
        for i in range(rate//8):
            out+=state[i].to_bytes(8,'little')
        if len(out)>=32: break
        state=_keccak_f(state)
    return out[:32]

def sel(sig): return keccak256(sig.encode()).hex()[:8]

if __name__=='__main__':
    import sys
    # self-test
    assert keccak256(b'').hex()=='c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470', 'empty vector fail'
    assert sel('transfer(address,uint256)')=='a9059cbb', 'transfer sel fail'
    assert sel('balanceOf(address)')=='70a08231','balanceOf fail'
    print("SELFTEST OK")
    sigs=[
     # pool
     'stake(uint256,uint256)','getSwapPrice(uint256)','getDiscountRate(uint256)','getAlignedDiscountRate(uint256)',
     'redeem(uint256)','checkpoint(uint256)','timeLock(uint256,uint256)','startFulMinging(uint256,uint256)',
     'endFulMinging(uint256)','getRewardRate(uint256)','getPendingReward(uint256)','getPendingPrincipal(uint256)',
     'setGovernance(address)','usdtToFoxPath(uint256)','foxToUsdtPath(uint256)','lpFoxToken()','stakedFoxToken()',
     'foxToken()','usdtToken()','swapRouter()','treasury()','referralAddress()','logAddress()','governance()',
     'discountRatioLogAddress()','rewardRatioLogAddress()','stakeDays()','discountRateFrom()','discountRateTo()',
     'stakeInfoMap(uint256)','fulMingingDaysMap(uint256)','owner()','initialize(address,uint256,address,address,address,address,address,address,address,address,address,address,uint256,uint256,uint256,uint256,address)',
     # treasury
     'lpBonds(uint256,uint256,uint256,address,uint256)','burnBonds(uint256,uint256,uint256,address,uint256)',
     'stake(uint256,uint256,bool)','redeem(uint256)','timeLock(uint256,address,uint256,uint256)',
     'timeLockFul(uint256,address,uint256,uint256)','lendFox(uint256)','retrieveUsdt(uint256)','rebase()',
     'startFulMinging()','fulMingingStatus()','setStakingPool(address)','setTimeLockPool(uint256,address)',
     'setFulTimeLockPool(uint256,address)','stakingPoolMap(address)','rewardFoxToken()','fulToken()',
     'foxDistributor()','fulDistributor()','rbsExecutor()','setFoxDistributor(address)','setRBSExecutor(address)',
     'referralMap(address)','getRatio(uint256)','getAlignedRatio(uint256)','getAmountsOut(uint256,address[])',
     'getReserves()','token0()','token1()','totalSupply()','kLast()','mint(address,uint256)','decimals()','symbol()',
    ]
    for s in sigs:
        print(f"{sel(s)}  {s}")
