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
    uint256 public constant unresolved_4b5f2055 = 1;
    uint256 public constant unresolved_08fe486d = 3;
    
    bytes32 store_f;
    mapping(bytes32 => bytes32) storage_map_d;
    address public unresolved_79502c55;
    address public unresolved_2aa84ce6;
    address public unresolved_8da5cb5b;
    address public unresolved_1864d8b6;
    mapping(bytes32 => bytes32) storage_map_g;
    
    event Event_8be0079c();
    event Event_89b8aa6a();
    error CustomError_00000000();
    event Event_f8dc9399();
    event Event_c38a0a8e();
    
    /// @custom:selector    0x20e3dbd4
    /// @custom:signature   Unresolved_20e3dbd4(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_20e3dbd4(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), "Invalid config");
        unresolved_79502c55 = (address(arg0)) | (uint96(unresolved_79502c55));
        emit Event_89b8aa6a(address(arg0));
    }
    
    /// @custom:selector    0x326d62af
    /// @custom:signature   Unresolved_326d62af(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_326d62af(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(!arg7 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x199ca2a7
    /// @custom:signature   Unresolved_199ca2a7(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_199ca2a7(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), "Invalid settlement vault");
        unresolved_2aa84ce6 = (address(arg0)) | (uint96(unresolved_2aa84ce6));
        emit Event_c38a0a8e(address(arg0));
    }
    
    /// @custom:selector    0x0dd403c0
    /// @custom:signature   Unresolved_0dd403c0(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0dd403c0(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0x25cdb5b5
    /// @custom:signature   Unresolved_25cdb5b5(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_25cdb5b5(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(!arg7 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x191a8bf7
    /// @custom:signature   Unresolved_191a8bf7(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_191a8bf7(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0x469a356a
    /// @custom:signature   Unresolved_469a356a(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_469a356a(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), "Invalid trade vault");
        unresolved_1864d8b6 = (address(arg0)) | (uint96(unresolved_1864d8b6));
        emit Event_f8dc9399(address(arg0));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_8da5cb5b = 0 | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
    }
    
    /// @custom:selector    0xe5711e8b
    /// @custom:signature   Unresolved_e5711e8b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e5711e8b(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), CustomError_1e4fbdf7());
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0x436c61696d576974685472616465526f75746572000000000000000000000014 == 0xff, CustomError_b3512b0c());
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
}