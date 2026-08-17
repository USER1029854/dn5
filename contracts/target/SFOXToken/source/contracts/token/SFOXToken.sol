// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

interface IPancakePair {
    function sync() external;
}

interface IPancakeRouter {
    function getAmountsOut(uint amountIn, address[] calldata path) external view returns (uint[] memory amounts);
}

/**
 * @title SFOXToken
 * @dev Main SFOX token.
 *      Total supply: 13.1 million
 *      Pool allocation: 11.1 million
 *      Settlement allocation target: 2 million
 *      Buy/Sell tax: 3.5% split across 3 channels
 *      Profit tax: 25% split across 3 channels
 *      Trading starts disabled
 *      All claim/sell interactions are routed through the settlement vault
 */
contract SFOXToken is ERC20, Ownable {
bytes32 public constant BUILD_TAG = keccak256("XHL_MAINNET_20260421_SFOX_R4");

    // ===== Constants =====
    uint256 public constant TOTAL_SUPPLY = 13_100_000 * 1e18;       // 13.1 million
    uint256 public constant POOL_AMOUNT = 11_100_000 * 1e18;        // 11.1 million pool allocation
    uint256 public constant INTERACTION_AMOUNT = 2_000_000 * 1e18;  // 2 million target reserve for settlement
    uint256 public constant RATE_BASE = 10000;

    uint256 public lastRecycleBlock; 
    uint256 public minBlocksAfterRecycle = 1;

    // ===== State =====

    // Trading switch
    bool public tradingEnabled;

    // Buy tax rate (base 10000, 350 = 3.5%)
    uint256 public buyTaxRate = 350;
    // Sell tax rate
    uint256 public sellTaxRate = 350;
    // Profit tax rate (2500 = 25%)
    uint256 public profitTaxRate = 2500;

    // Three tax payout channels
    address public taxChannel1;
    address public taxChannel2;
    address public taxChannel3;

    // Tax channel split ratios (base 10000, sum must equal 10000)
    uint256 public taxShare1 = 3334;
    uint256 public taxShare2 = 3333;
    uint256 public taxShare3 = 3333;

    // Three profit-tax payout channels
    address public profitChannel1;
    address public profitChannel2;
    address public profitChannel3;

    // Profit-tax channel split ratios
    uint256 public profitShare1 = 3334;
    uint256 public profitShare2 = 3333;
    uint256 public profitShare3 = 3333;

    // External contract addresses
    address public settlementVault;
    address public sfoxUsdtPair;
    address public router;
    address public payToken;

    // DEX pairs used to determine buy/sell direction
    mapping(address => bool) public isPair;

    // Tax-exempt addresses
    mapping(address => bool) public isExempt;

    // Addresses allowed to trigger recycle
    mapping(address => bool) public isOperator;

    // User cost basis in USDT terms, used for profit-tax calculation
    mapping(address => uint256) public costBasis;

    // ===== Events =====
    event TradingEnabled(bool enabled);
    event TaxRateUpdated(uint256 buyRate, uint256 sellRate);
    event ProfitTaxRateUpdated(uint256 rate);
    event TaxChannelsUpdated(address ch1, address ch2, address ch3);
    event ProfitChannelsUpdated(address ch1, address ch2, address ch3);
    event PairUpdated(address pair, bool status);
    event ExemptUpdated(address account, bool status);
    event OperatorUpdated(address operator, bool status);
    event RecycleExecuted(uint256 amount, uint256 blockNumber);

    constructor() ERC20("SFOX", "SFOX") Ownable(msg.sender) {
        isExempt[msg.sender] = true;
        isExempt[address(this)] = true;
        isOperator[msg.sender] = true;

        // Mint the full supply to the deployer for manual distribution
        _mint(msg.sender, TOTAL_SUPPLY);
    }

    // ===== Core transfer hook =====
    function _update(address from, address to, uint256 amount) internal override {
        // Do not tax mint or burn
        if (from == address(0) || to == address(0)) {
            super._update(from, to, amount);
            return;
        }

        // Skip taxation for exempt addresses
        if (isExempt[from] || isExempt[to]) {
            super._update(from, to, amount);
            return;
        }

        // Only exempt addresses can transfer before trading is enabled
        require(tradingEnabled, "Trading not enabled");

        bool isSwap = isPair[from] || isPair[to];
        if (isSwap) {
            require(block.number > lastRecycleBlock + minBlocksAfterRecycle,
                    "Swap: Cannot trade in the same or too soon after recycle block");
        }

        uint256 taxAmount = 0;

        // Buy: tokens coming from a pair
        if (isPair[from]) {
            taxAmount = (amount * buyTaxRate) / RATE_BASE;
            uint256 received = amount;
            if (taxAmount > 0 && taxAmount < amount) {
                _distributeTax(from, taxAmount);
                received = amount - taxAmount;
            }

            // Record the user's buy cost in USDT terms
            costBasis[to] += _getUsdtValue(received);
            super._update(from, to, received);
            return;
        }

        // Sell: tokens sent into a pair
        if (isPair[to]) {
            taxAmount = (amount * sellTaxRate) / RATE_BASE;

            // Profit tax based on the current USDT value
            uint256 profitTax = 0;
            if (profitTaxRate > 0) {
                uint256 sellValue = _getUsdtValue(amount);
                if (sellValue > 0) {
                    if (costBasis[from] >= sellValue) {
                        // The user is still below cost basis, so no profit tax applies
                        costBasis[from] -= sellValue;
                    } else {
                        // Only the profit portion is subject to profit tax
                        uint256 profit = sellValue - costBasis[from];
                        costBasis[from] = 0;

                        // Convert the profit portion back to SFOX amount for taxation
                        uint256 profitSfox = (amount * profit) / sellValue;
                        profitTax = (profitSfox * profitTaxRate) / RATE_BASE;
                    }
                }
            }

            // Total deduction = sell tax + profit tax
            uint256 totalDeduct = taxAmount + profitTax;
            if (totalDeduct > amount) {
                totalDeduct = amount;
                taxAmount = taxAmount > totalDeduct ? totalDeduct : taxAmount;
                profitTax = totalDeduct - taxAmount;
            }

            if (taxAmount > 0) _distributeTax(from, taxAmount);
            if (profitTax > 0) _distributeProfitTax(from, profitTax);
            super._update(from, to, amount - totalDeduct);
            return;
        }

        // Regular wallet-to-wallet transfers are not taxed
        super._update(from, to, amount);
    }

    // Returns the USDT value for a given SFOX amount
    function _getUsdtValue(uint256 sfoxAmount) internal view returns (uint256) {
        if (router == address(0) || payToken == address(0) || sfoxAmount == 0) return 0;
        address[] memory path = new address[](2);
        path[0] = address(this);
        path[1] = payToken;
        try IPancakeRouter(router).getAmountsOut(sfoxAmount, path) returns (uint[] memory amounts) {
            return amounts[1];
        } catch {
            return 0;
        }
    }

    // Distributes buy/sell tax across the three tax channels
    function _distributeTax(address from, uint256 taxAmount) internal {
        if (taxChannel1 == address(0) || taxChannel2 == address(0) || taxChannel3 == address(0)) {
            super._update(from, address(this), taxAmount);
            return;
        }

        uint256 amount1 = (taxAmount * taxShare1) / RATE_BASE;
        uint256 amount2 = (taxAmount * taxShare2) / RATE_BASE;
        uint256 amount3 = taxAmount - amount1 - amount2;

        super._update(from, taxChannel1, amount1);
        super._update(from, taxChannel2, amount2);
        super._update(from, taxChannel3, amount3);
    }

    // Distributes profit tax across the three profit channels
    function _distributeProfitTax(address from, uint256 taxAmount) internal {
        if (profitChannel1 == address(0) || profitChannel2 == address(0) || profitChannel3 == address(0)) {
            super._update(from, address(this), taxAmount);
            return;
        }

        uint256 amount1 = (taxAmount * profitShare1) / RATE_BASE;
        uint256 amount2 = (taxAmount * profitShare2) / RATE_BASE;
        uint256 amount3 = taxAmount - amount1 - amount2;

        super._update(from, profitChannel1, amount1);
        super._update(from, profitChannel2, amount2);
        super._update(from, profitChannel3, amount3);
    }

    /// @notice Moves SFOX from the pair back into the settlement vault to keep a 2 million reserve target
    function recycle() external {
        require(isOperator[msg.sender] || msg.sender == owner(), "Not operator");
        require(sfoxUsdtPair != address(0), "pair not set 0");
        require(settlementVault != address(0), "vault not set 0");

        uint256 vaultBalance = balanceOf(settlementVault);
        if (vaultBalance >= INTERACTION_AMOUNT) return;

        uint256 needed = INTERACTION_AMOUNT - vaultBalance;
        uint256 pairBalance = balanceOf(sfoxUsdtPair);
        uint256 maxRecycle = pairBalance / 3;
        uint256 recycleAmount = needed >= maxRecycle ? maxRecycle : needed;

        if (recycleAmount > 0) {
            super._update(sfoxUsdtPair, settlementVault, recycleAmount);
            IPancakePair(sfoxUsdtPair).sync();

            lastRecycleBlock = block.number;
            emit RecycleExecuted(recycleAmount, block.number);
        }
    }

    function setMinBlocksAfterRecycle(uint256 _blocks) external onlyOwner {
        require(_blocks <= 10, "Too large cooldown");
        minBlocksAfterRecycle = _blocks;
    }

    // ===== Admin functions =====

    function enableTrading() external onlyOwner {
        tradingEnabled = true;
        emit TradingEnabled(true);
    }

    function disableTrading() external onlyOwner {
        tradingEnabled = false;
        emit TradingEnabled(false);
    }

    function setTaxRates(uint256 _buyRate, uint256 _sellRate) external onlyOwner {
        require(_buyRate <= 1000 && _sellRate <= 1000, "Tax too high END"); // max 10%
        buyTaxRate = _buyRate;
        sellTaxRate = _sellRate;
        emit TaxRateUpdated(_buyRate, _sellRate);
    }

    function setProfitTaxRate(uint256 _rate) external onlyOwner {
        require(_rate <= 5000, "Tax too high END"); // max 50%
        profitTaxRate = _rate;
        emit ProfitTaxRateUpdated(_rate);
    }

    function setTaxChannels(
        address _ch1, address _ch2, address _ch3,
        uint256 _share1, uint256 _share2, uint256 _share3
    ) external onlyOwner {
        require(_share1 + _share2 + _share3 == RATE_BASE, "Shares must sum to 10000");
        require(_ch1 != address(0) && _ch2 != address(0) && _ch3 != address(0), "Zero channel");
        taxChannel1 = _ch1;
        taxChannel2 = _ch2;
        taxChannel3 = _ch3;
        taxShare1 = _share1;
        taxShare2 = _share2;
        taxShare3 = _share3;
        emit TaxChannelsUpdated(_ch1, _ch2, _ch3);
    }

    function setProfitChannels(
        address _ch1, address _ch2, address _ch3,
        uint256 _share1, uint256 _share2, uint256 _share3
    ) external onlyOwner {
        require(_share1 + _share2 + _share3 == RATE_BASE, "Shares must sum to 10000");
        require(_ch1 != address(0) && _ch2 != address(0) && _ch3 != address(0), "Zero channel");
        profitChannel1 = _ch1;
        profitChannel2 = _ch2;
        profitChannel3 = _ch3;
        profitShare1 = _share1;
        profitShare2 = _share2;
        profitShare3 = _share3;
        emit ProfitChannelsUpdated(_ch1, _ch2, _ch3);
    }

    function setPair(address _pair, bool _status) external onlyOwner {
        isPair[_pair] = _status;
        emit PairUpdated(_pair, _status);
    }

    function setExempt(address _account, bool _status) external onlyOwner {
        isExempt[_account] = _status;
        emit ExemptUpdated(_account, _status);
    }

    function setOperator(address _account, bool _status) external onlyOwner {
        isOperator[_account] = _status;
        emit OperatorUpdated(_account, _status);
    }

    function setSettlementVault(address _vault) external onlyOwner {
        require(_vault != address(0), "Invalid vault");
        isExempt[settlementVault] = false;
        settlementVault = _vault;
        isExempt[_vault] = true;
    }

    function setSfoxUsdtPair(address _pair) external onlyOwner {
        sfoxUsdtPair = _pair;
    }

    function setRouter(address _router) external onlyOwner {
        router = _router;
    }

    function setPayToken(address _payToken) external onlyOwner {
        payToken = _payToken;
    }
}
