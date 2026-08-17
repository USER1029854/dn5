// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title FOXToken
 * @dev Secondary FOX token.
 *      Total supply: 1 billion
 *      Pool allocation: 10% (100 million)
 *      Mining allocation: 90% (900 million)
 *      Tax rate: 3% on both buys and sells, split across 3 channels
 *      Trading starts disabled
 */
contract FOXToken is ERC20, Ownable {
bytes32 public constant BUILD_TAG = keccak256("XHL_MAINNET_20260421_FOX_R3");

    // ===== Constants =====
    uint256 public constant TOTAL_SUPPLY = 1_000_000_000 * 1e18;    // 1 billion
    uint256 public constant POOL_AMOUNT = 100_000_000 * 1e18;       // 100 million (10%) pool allocation
    uint256 public constant MINING_AMOUNT = 900_000_000 * 1e18;     // 900 million (90%) mining allocation

    uint256 public constant RATE_BASE = 10000;

    // ===== State =====

    bool public tradingEnabled;

    // Unified buy/sell tax rate (300 = 3%)
    uint256 public taxRate = 300;

    // Three tax payout channels
    address public taxChannel1;
    address public taxChannel2;
    address public taxChannel3;

    // Tax split ratios (base 10000)
    uint256 public taxShare1 = 3334;
    uint256 public taxShare2 = 3333;
    uint256 public taxShare3 = 3333;

    // Mining pool address
    address public miningPool;

    // DEX pairs
    mapping(address => bool) public isPair;

    // Tax-exempt addresses
    mapping(address => bool) public isExempt;

    // ===== Events =====
    event TradingEnabled(bool enabled);
    event TaxRateUpdated(uint256 rate);
    event TaxChannelsUpdated(address ch1, address ch2, address ch3);
    event PairUpdated(address pair, bool status);
    event ExemptUpdated(address account, bool status);

    constructor() ERC20("FOX", "FOX") Ownable(msg.sender) {
        isExempt[msg.sender] = true;
        isExempt[address(this)] = true;

        // Mint the full supply to the deployer for manual distribution
        _mint(msg.sender, TOTAL_SUPPLY);
    }

    function _update(address from, address to, uint256 amount) internal override {
        if (from == address(0) || to == address(0)) {
            super._update(from, to, amount);
            return;
        }

        if (isExempt[from] || isExempt[to]) {
            super._update(from, to, amount);
            return;
        }

        require(tradingEnabled, "Trading not enabled");

        uint256 taxAmount = 0;

        if (isPair[from] || isPair[to]) {
            taxAmount = (amount * taxRate) / RATE_BASE;
        }

        if (taxAmount > 0 && taxAmount < amount) {
            _distributeTax(from, taxAmount);
            super._update(from, to, amount - taxAmount);
        } else {
            super._update(from, to, amount);
        }
    }

    function _distributeTax(address from, uint256 taxAmount) internal {
        if (taxChannel1 == address(0) || taxChannel2 == address(0) || taxChannel3 == address(0)) {
            // If channels are unset, temporarily keep the tax in the token contract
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

    // ===== Admin functions =====

    function enableTrading() external onlyOwner {
        tradingEnabled = true;
        emit TradingEnabled(true);
    }

    function disableTrading() external onlyOwner {
        tradingEnabled = false;
        emit TradingEnabled(false);
    }

    function setTaxRate(uint256 _rate) external onlyOwner {
        require(_rate <= 1000, "Tax too high 0"); // max 10%
        taxRate = _rate;
        emit TaxRateUpdated(_rate);
    }

    function setTaxChannels(
        address _ch1, address _ch2, address _ch3,
        uint256 _share1, uint256 _share2, uint256 _share3
    ) external onlyOwner {
        require(_share1 + _share2 + _share3 == RATE_BASE, "Shares must sum to 10000");
        require(_ch1 != address(0) && _ch2 != address(0) && _ch3 != address(0), "Zero channel END");
        taxChannel1 = _ch1;
        taxChannel2 = _ch2;
        taxChannel3 = _ch3;
        taxShare1 = _share1;
        taxShare2 = _share2;
        taxShare3 = _share3;
        emit TaxChannelsUpdated(_ch1, _ch2, _ch3);
    }

    function setPair(address _pair, bool _status) external onlyOwner {
        isPair[_pair] = _status;
        emit PairUpdated(_pair, _status);
    }

    function setExempt(address _account, bool _status) external onlyOwner {
        isExempt[_account] = _status;
        emit ExemptUpdated(_account, _status);
    }

    function setMiningPool(address _pool) external onlyOwner {
        require(_pool != address(0), "Invalid pool END");
        isExempt[miningPool] = false;
        miningPool = _pool;
        isExempt[_pool] = true;
    }
}
