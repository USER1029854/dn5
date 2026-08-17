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
    uint256 public constant unresolved_aaef5342 = 24818949874852972854077717716841619886288435525021292735169642778055073080003;
    
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_d;
    address public unresolved_79502c55;
    bytes32 store_b;
    address public unresolved_8da5cb5b;
    
    event Event_90890809();
    event Event_780503ee();
    error CustomError_00000000();
    event Event_8be0079c();
    
    /// @custom:selector    0x8092be4a
    /// @custom:signature   Unresolved_8092be4a(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8092be4a(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0xc10fee38
    /// @custom:signature   Unresolved_c10fee38(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c10fee38(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(0x02 - store_b, CustomError_3ee5aeb5());
        store_b = 0x02;
        address var_c = msg.sender;
        require(address(unresolved_79502c55).code.length);
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_29edcf13(var_c); // staticcall
        require(arg1 > 0, "LP already executed END");
        uint256 var_a = arg0;
        require(!storage_map_d[var_a], "LP already executed END");
        var_c = 0x20;
        var_e = 0x17;
        var_f = 0x4c5020616c726561647920657865637574656420454e44000000000000000000;
        var_a = arg0;
        storage_map_d[var_a] = block.timestamp;
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_96336b30(var_c); // staticcall
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (address(var_g.length)));
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_c24c6228(var_e); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (address(var_g.length)));
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_0758d924(var_f); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (address(var_g.length)));
        address var_k = address(this);
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_70a08231(var_k); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0x20), "Insufficient USDT");
        require(!(var_g.length < arg1), "Insufficient USDT");
        require(0x02);
        require(!(arg1 - (arg1 / 0x02)) > arg1);
        uint256 var_m = address(var_g.length);
        uint256 var_n = arg1;
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_095ea7b3(var_m); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == var_g.length);
        var_g = var_g + 0x60;
        address var_v = address(this);
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_70a08231(var_v); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(!0x012c > (block.timestamp + 0x012c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_x = var_n / 0x02;
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_38ed1739(var_x); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(!var_g.length > 0xffffffffffffffff);
        require((var_g + ret0.length) > ((var_g + var_g.length) + 0x1f));
        require(!(var_ad) > 0xffffffffffffffff);
        require(!((var_g + (uint248((var_ae << 0x05) + 0x3f))) > 0xffffffffffffffff) | ((var_g + (uint248((var_ae << 0x05) + 0x3f))) < var_g));
        var_g = var_g + (uint248((var_ae << 0x05) + 0x3f));
        require(!(0x20 + ((var_g + var_g.length) + (var_ae << 0x05))) > (var_g + ret0.length));
        require(!((var_g + var_g.length) + 0x20) < (0x20 + ((var_g + var_g.length) + (var_ae << 0x05))));
        address var_z = address(this);
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_70a08231(var_z); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(!(var_g.length - var_g.length) > var_g.length);
        require((var_g.length - var_g.length) > 0);
        var_ab = address(var_g.length);
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_095ea7b3(var_ab); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == var_g.length);
        require(!0x012c > (block.timestamp + 0x012c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_ac = address(var_g.length);
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_e8e33700(var_ac); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x60);
        emit Event_780503ee(arg0, arg1, var_g.length - var_g.length, var_at);
        store_b = 0x01;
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
    
    /// @custom:selector    0x20e3dbd4
    /// @custom:signature   Unresolved_20e3dbd4(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_20e3dbd4(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), "Invalid END");
        unresolved_79502c55 = (address(arg0)) | (uint96(unresolved_79502c55));
    }
    
    /// @custom:selector    0x3836cb11
    /// @custom:signature   Unresolved_3836cb11(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3836cb11(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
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
    
    /// @custom:selector    0x01e33667
    /// @custom:signature   Unresolved_01e33667(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01e33667(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xb6b55f25
    /// @custom:signature   Unresolved_b6b55f25(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b55f25(uint256 arg0) public {
        require(0x02 - store_b, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg0 > 0);
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_96336b30(var_c); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_5274afe7());
        require(var_d.length == (address(var_d.length)), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_e = address(msg.sender);
        address var_f = address(this);
        uint256 var_g = arg0;
        (bool success, bytes memory ret0) = address(var_d.length).Unresolved_23b872dd(var_e, var_f); // call
        require(success & (var_a == 0x01), CustomError_5274afe7());
        var_d = var_d;
        uint256 var_j = address(var_d.length);
        address var_a = msg.sender;
        require(!storage_map_d[var_a] > (arg0 + storage_map_d[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = var_g + storage_map_d[var_a];
        var_a = msg.sender;
        emit Event_90890809(msg.sender, arg0, storage_map_d[var_a]);
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_c24c6228(var_j); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_d.length == (address(var_d.length)));
        require(!address(var_d.length));
        require(address(var_d.length).code.length);
        (bool success, bytes memory ret0) = address(var_d.length).Unresolved_0f23cbaa(var_m); // call
        store_b = 0x01;
        store_b = 0x01;
        store_b = 0x01;
        require(!bytes1(!success));
        var_d = var_d;
        require(success & ((!ret0.length) & (address(var_d.length).code.length > 0)), CustomError_5274afe7());
    }
}