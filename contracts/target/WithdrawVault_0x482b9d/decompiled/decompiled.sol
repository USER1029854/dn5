// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant unresolved_aaef5342 = 194453482075301946502781511203148938588371954022110985657356108739316820841;
    
    bytes32 store_f;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_a;
    address public unresolved_79502c55;
    mapping(bytes32 => bytes32) storage_map_b;
    address public unresolved_8da5cb5b;
    
    error CustomError_00000000();
    event Event_f279e6a1();
    event Event_8be0079c();
    
    /// @custom:selector    0x01e33667
    /// @custom:signature   Unresolved_01e33667(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01e33667(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xfe55892d
    /// @custom:signature   Unresolved_fe55892d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_fe55892d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(!arg3 > 0xffffffffffffffff);
        require(!(arg3) > 0xffffffffffffffff);
        require(0x02 - store_a, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!(block.timestamp > arg2), "Already withdrawn EN");
        require(arg1 > 0, "Already withdrawn EN");
        uint256 var_a = arg0;
        var_c = 0x04;
        require(!(bytes1(storage_map_b[var_a])), "Already withdrawn EN");
        require(!0x482b9d04587c77e1d6dc00ff6a3a07830a24e3e5 == address(this));
        require(!block.chainid == 0x38);
        var_l = var_l + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        require(0x41 - var_l.length);
        require(!(var_r) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(var_c);
        require(address(var_aa), CustomError_f645eedf());
        require(!(0 > 0x03), CustomError_f645eedf());
        require(0, CustomError_f645eedf());
        require(!(0 > 0x03), CustomError_f645eedf());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_f645eedf());
        require(!(0 > 0x03), CustomError_fce698f7());
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe, CustomError_fce698f7());
        require(!(0 > 0x03), CustomError_d78bce0c());
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd, CustomError_d78bce0c());
        var_ac = 0;
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_238ac933(var_ac); // staticcall
        var_l = var_l + (uint248(ret0.length + 0x1f));
        require(!(((var_l + ret0.length) - var_l) < 0x20), "Invalid signature");
        require(var_l.length == (address(var_l.length)), "Invalid signature");
        require(address(var_aa) == (address(var_l.length)), "Invalid signature");
        uint256 var_ad = 0x20;
        var_a = arg0;
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_96336b30(var_ad); // staticcall
        var_l = var_l + (uint248(ret0.length + 0x1f));
        require(!(((var_l + ret0.length) - var_l) < 0x20), CustomError_5274afe7());
        require(var_l.length == (address(var_l.length)), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        var_ab = address(msg.sender);
        uint256 var_ag = arg1;
        (bool success, bytes memory ret0) = address(var_l.length).Unresolved_a9059cbb(var_ab, var_ag, var_ah); // call
        require(success & (var_a == 0x01), CustomError_5274afe7());
        var_l = var_l;
        var_ae = address(var_l.length);
        emit Event_f279e6a1(msg.sender, arg0, arg1);
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_c24c6228(var_ae); // staticcall
        require(!bytes1(!success));
        var_l = var_l;
        require(success & ((!ret0.length) & (address(var_l.length).code.length > 0)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0x482edb07
    /// @custom:signature   Unresolved_482edb07() public returns (uint256)
    function Unresolved_482edb07() public returns (uint256) {
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_96336b30(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
        address var_e = address(this);
        (bool success, bytes memory ret0) = address(var_c.length).Unresolved_70a08231(var_e); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_8da5cb5b = 0 | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
    }
    
    /// @custom:selector    0x20e3dbd4
    /// @custom:signature   Unresolved_20e3dbd4(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_20e3dbd4(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), "Invalid");
        unresolved_79502c55 = (address(arg0)) | (uint96(unresolved_79502c55));
    }
    
    /// @custom:selector    0x913fdd1a
    /// @custom:signature   Unresolved_913fdd1a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_913fdd1a(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_e[var_b]));
    }
    
    /// @custom:selector    0xed24911d
    /// @custom:signature   Unresolved_ed24911d() public view returns (uint256)
    function Unresolved_ed24911d() public view returns (uint256) {
        if (!0x482b9d04587c77e1d6dc00ff6a3a07830a24e3e5 == address(this)) {
            if (!block.chainid == 0x38) {
                return 0x4a24bf814c7fdc473cca34907ac6a96fceade99e7678892a9ea3a6ca6cf60f57;
                return keccak256(var_i);
            }
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0x57697468647261775661756c740000000000000000000000000000000000000d == 0xff, CustomError_b3512b0c());
        require(bytes1(store_f), CustomError_b3512b0c());
        require(bytes1(store_f) - ((store_f >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_f >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_f), CustomError_b3512b0c());
        require(bytes1(store_f) - ((store_f >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_f >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_f >> 0x01), CustomError_b3512b0c());
        var_a = 0x01;
        require((0x20 + var_c) + (store_f >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, block.chainid, address(this), 0, (((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, var_c.length, var_c.length, var_c.length);
    }
    
    /// @custom:selector    0xabe73ef5
    /// @custom:signature   Unresolved_abe73ef5(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_abe73ef5(uint256 arg0) public {
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_96336b30(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_5274afe7());
        require(var_c.length == (address(var_c.length)), CustomError_5274afe7());
        var_d = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_e = address(msg.sender);
        address var_f = address(this);
        (bool success, bytes memory ret0) = address(var_c.length).Unresolved_23b872dd(var_e, var_f); // call
        require(success & (var_d == 0x01), CustomError_5274afe7());
        var_c = var_c;
        require(!bytes1(!success));
        var_c = var_c;
        require(success & ((!ret0.length) & (address(var_c.length).code.length > 0)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), CustomError_1e4fbdf7());
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
    }
}