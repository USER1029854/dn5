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
    uint256 public constant unresolved_aaef5342 = 60356160874346745091452873426131870993840317807288290164726088034549929037939;
    
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    uint256 public unresolved_b17da163;
    address public unresolved_79502c55;
    uint256 public unresolved_6666c146;
    uint256 public unresolved_3d5e95f2;
    bytes32 store_i;
    bytes32 store_f;
    address public unresolved_8da5cb5b;
    
    error CustomError_00000000();
    event Event_8a59113e();
    event Event_8be0079c();
    
    /// @custom:selector    0x20e3dbd4
    /// @custom:signature   Unresolved_20e3dbd4(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_20e3dbd4(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), "Invalid");
        unresolved_79502c55 = (address(arg0)) | (uint96(unresolved_79502c55));
    }
    
    /// @custom:selector    0xed24911d
    /// @custom:signature   Unresolved_ed24911d() public view returns (uint256)
    function Unresolved_ed24911d() public view returns (uint256) {
        if (!0x713b5b975d21fc8c182a1cf37daf42709e1ac727 == address(this)) {
            if (!block.chainid == 0x38) {
                return 0x680bc33fbd2bc0e029db889ef75fdaf5fc39dc3a225e8a25431ab3177b147728;
                return keccak256(var_i);
            }
        }
    }
    
    /// @custom:selector    0xca313e56
    /// @custom:signature   Unresolved_ca313e56(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca313e56(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_e[var_b]));
    }
    
    /// @custom:selector    0x62de52a8
    /// @custom:signature   Unresolved_62de52a8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_62de52a8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(!arg4 > 0xffffffffffffffff);
        require(!(arg4) > 0xffffffffffffffff);
        require(0x02 - store_f, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(!(block.timestamp > arg3), "Already claimed");
        require(arg1 > 0, "Already claimed");
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_g[var_a])), "Already claimed");
        require(!0x713b5b975d21fc8c182a1cf37daf42709e1ac727 == address(this));
        require(!block.chainid == 0x38);
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_238ac933(var_r); // staticcall
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!(((var_m + ret0.length) - var_m) < 0x20), "Invalid signature END");
        require(var_m.length == (address(var_m.length)), "Invalid signature END");
        var_m = var_m + (0x20 + (((0x1f + (arg4)) / 0x20) * 0x20));
        var_q = msg.data[36:36];
        require(0x41 - var_m.length, "Invalid signature END");
        require(!(var_u > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "Invalid signature END");
        require(!(0x03 > 0x03), "Invalid signature END");
        require(0x03, "Invalid signature END");
        require(0 == (address(var_m.length)), "Invalid signature END");
        var_a = arg0;
        var_c = 0x05;
        storage_map_g[var_a] = 0x01 | (uint248(storage_map_g[var_a]));
        require(!(unresolved_3d5e95f2 > (unresolved_b17da163 + unresolved_3d5e95f2)), CustomError_f645eedf());
        require(!(0x03 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x03 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x03 > 0x03), CustomError_d78bce0c());
        require(0, CustomError_d78bce0c());
        var_m = var_m + 0x20;
        require(var_c);
        if (address(var_ah)) {
        }
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_238ac933(var_ak); // staticcall
    }
    
    /// @custom:selector    0xfcedffd7
    /// @custom:signature   Unresolved_fcedffd7(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_fcedffd7(uint256 arg0, uint256 arg1) public {
        address var_b = msg.sender;
        require(address(unresolved_79502c55).code.length);
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_5577210a(var_b); // staticcall
        require(!(arg0 > (arg1 + arg0)), "Ratio exceeds 100");
        require((arg1 + arg0) > 0, "Ratio exceeds 100");
        require(!(arg0 > (arg1 + arg0)), "Ratio exceeds 100");
        require(!((arg1 + arg0) > 0x64), "Ratio exceeds 100");
        unresolved_3d5e95f2 = arg0;
        unresolved_b17da163 = arg1;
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
    
    /// @custom:selector    0xfe6b0b55
    /// @custom:signature   Unresolved_fe6b0b55() public returns (uint256)
    function Unresolved_fe6b0b55() public returns (uint256) {
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_c24c6228(var_b); // staticcall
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
    
    /// @custom:selector    0x960a60a9
    /// @custom:signature   Unresolved_960a60a9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_960a60a9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(!arg4 > 0xffffffffffffffff);
        require(!(arg4) > 0xffffffffffffffff);
        require(0x02 - store_f, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(!(block.timestamp > arg3), "Already redeemed");
        require(arg1 > 0, "Already redeemed");
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_g[var_a])), "Already redeemed");
        require(!0x713b5b975d21fc8c182a1cf37daf42709e1ac727 == address(this));
        require(!block.chainid == 0x38);
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_238ac933(var_r); // staticcall
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!(((var_m + ret0.length) - var_m) < 0x20), "Invalid signature");
        require(var_m.length == (address(var_m.length)), "Invalid signature");
        var_m = var_m + (0x20 + (((0x1f + (arg4)) / 0x20) * 0x20));
        var_q = msg.data[36:36];
        require(0x41 - var_m.length, "Invalid signature");
        require(!(var_u > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "Invalid signature");
        require(!(0x03 > 0x03), "Invalid signature");
        require(0x03, "Invalid signature");
        require(0 == (address(var_m.length)), "Invalid signature");
        var_w = 0x20;
        var_x = 0x11;
        var_y = 0x496e76616c6964207369676e6174757265000000000000000000000000000000;
        var_a = arg0;
        var_c = 0x04;
        storage_map_g[var_a] = 0x01 | (uint248(storage_map_g[var_a]));
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_c24c6228(var_w); // staticcall
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!((var_m + ret0.length) - var_m) < 0x20);
        require(var_m.length == (address(var_m.length)));
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_96336b30(var_x); // staticcall
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!((var_m + ret0.length) - var_m) < 0x20);
        require(var_m.length == (address(var_m.length)));
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_0758d924(var_y); // staticcall
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!((var_m + ret0.length) - var_m) < 0x20);
        require(var_m.length == (address(var_m.length)));
        var_m = var_m + 0x60;
        uint256 var_ac = msg.data[4:68];
        uint256 var_ag = arg1;
        (bool success, bytes memory ret0) = address(var_m.length).Unresolved_1f00ca74(var_ag); // staticcall
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!((var_m + ret0.length) - var_m) < 0x20);
        require(!var_m.length > 0xffffffffffffffff);
        require((var_m + ret0.length) > ((var_m + var_m.length) + 0x1f));
        require(!(var_aj) > 0xffffffffffffffff);
        require(!((var_m + (uint248((var_ak << 0x05) + 0x3f))) > 0xffffffffffffffff) | ((var_m + (uint248((var_ak << 0x05) + 0x3f))) < var_m));
        var_m = var_m + (uint248((var_ak << 0x05) + 0x3f));
        require(!(0x20 + ((var_m + var_m.length) + (var_ak << 0x05))) > (var_m + ret0.length));
        require(!((var_m + var_m.length) + 0x20) < (0x20 + ((var_m + var_m.length) + (var_ak << 0x05))));
        var_ai = address(this);
        (bool success, bytes memory ret0) = address(var_m.length).Unresolved_70a08231(var_ai); // staticcall
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!(((var_m + ret0.length) - var_m) < 0x20), "Insufficient SFOX reserve");
        require(!(var_m.length < (var_an)), "Insufficient SFOX reserve");
        var_ap = address(var_m.length);
        (bool success, bytes memory ret0) = address(var_m.length).Unresolved_095ea7b3(var_ap); // call
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!((var_m + ret0.length) - var_m) < 0x20);
        require(var_m.length == var_m.length);
        require(!0x012c > (block.timestamp + 0x012c));
        var_aq = var_as;
        (bool success, bytes memory ret0) = address(var_m.length).Unresolved_38ed1739(var_aq); // call
        var_m = var_m + (uint248(ret0.length + 0x1f));
        require(!(((var_m + ret0.length) - var_m) < 0x20), CustomError_5274afe7());
        require(!(var_m.length > 0xffffffffffffffff), CustomError_5274afe7());
        require((var_m + ret0.length) > ((var_m + var_m.length) + 0x1f), CustomError_5274afe7());
        require(!(var_aj > 0xffffffffffffffff), CustomError_5274afe7());
        require(!(((var_m + (uint248((var_ak << 0x05) + 0x3f))) > 0xffffffffffffffff) | ((var_m + (uint248((var_ak << 0x05) + 0x3f))) < var_m)), CustomError_5274afe7());
        var_m = var_m + (uint248((var_ak << 0x05) + 0x3f));
        require(!((0x20 + ((var_m + var_m.length) + (var_ak << 0x05))) > (var_m + ret0.length)), CustomError_5274afe7());
        require(!(((var_m + var_m.length) + 0x20) < (0x20 + ((var_m + var_m.length) + (var_ak << 0x05)))), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_v = address(msg.sender);
        uint256 var_az = arg1;
        (bool success, bytes memory ret0) = address(var_m.length).Unresolved_a9059cbb(var_v, var_az, var_ba); // call
        require(success & (var_a == 0x01), CustomError_5274afe7());
        var_m = var_m;
        emit Event_8a59113e(msg.sender, arg0, arg1, var_as);
        store_f = 0x01;
        require(!bytes1(!success));
        var_m = var_m;
        require(success & ((!ret0.length) & (address(var_m.length).code.length > 0)), CustomError_5274afe7());
        emit Event_8a59113e(msg.sender, arg0, arg1, var_as);
        store_f = 0x01;
        require(!(0x03 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x03 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x03 > 0x03), CustomError_d78bce0c());
        require(0, CustomError_d78bce0c());
        var_m = var_m + 0x20;
        require(var_c);
        if (address(var_bg)) {
        }
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_238ac933(var_bj); // staticcall
    }
    
    /// @custom:selector    0x3357998a
    /// @custom:signature   Unresolved_3357998a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3357998a(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_e[var_b]));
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
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0x536574746c656d656e745661756c74000000000000000000000000000000000f == 0xff, CustomError_b3512b0c());
        require(bytes1(store_i), CustomError_b3512b0c());
        require(bytes1(store_i) - ((store_i >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_i >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_i), CustomError_b3512b0c());
        require(bytes1(store_i) - ((store_i >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_i >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_i >> 0x01), CustomError_b3512b0c());
        var_a = 0x01;
        require((0x20 + var_c) + (store_i >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, block.chainid, address(this), 0, (((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, var_c.length, var_c.length, var_c.length);
    }
    
    /// @custom:selector    0x01e33667
    /// @custom:signature   Unresolved_01e33667(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01e33667(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}