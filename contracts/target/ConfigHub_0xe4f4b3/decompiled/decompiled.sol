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
    uint256 public constant unresolved_aaef5342 = 83959466839008002402151113154070275709069997280162858814995670312587327311666;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    address public unresolved_2aa84ce6;
    address public unresolved_0758d924;
    address public unresolved_238ac933;
    address public unresolved_24e7964a;
    mapping(bytes32 => bytes32) storage_map_n;
    address public unresolved_8da5cb5b;
    address public unresolved_d0d0ed05;
    address public unresolved_57d42594;
    address public unresolved_06f390b1;
    address public unresolved_f851a440;
    address public unresolved_c24c6228;
    address public unresolved_d7cd3949;
    address public unresolved_96336b30;
    
    error CustomError_00000000();
    event Event_966c160e();
    event Event_f611fec7();
    event Event_101b8081();
    event Event_2d025324();
    event Event_8be0079c();
    
    /// @custom:selector    0xb68c3475
    /// @custom:signature   Unresolved_b68c3475(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b68c3475(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_57d42594 = (address(arg0)) | (uint96(unresolved_57d42594));
        emit Event_f611fec7(0x40, address(arg0), 0x08, 0x666f78546f6b656e000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x558a7297
    /// @custom:signature   Unresolved_558a7297(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_558a7297(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        address var_c = address(arg0);
        storage_map_c[var_c] = arg1 | (uint248(storage_map_c[var_c]));
        emit Event_966c160e(address(arg0), arg1);
    }
    
    /// @custom:selector    0xcd866f94
    /// @custom:signature   Unresolved_cd866f94(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cd866f94(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_d0d0ed05 = (address(arg0)) | (uint96(unresolved_d0d0ed05));
        emit Event_f611fec7(0x40, address(arg0), 0x0d, 0x77697468647261775661756c7400000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x6d70f7ae
    /// @custom:signature   Unresolved_6d70f7ae(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6d70f7ae(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_f[var_b]));
    }
    
    /// @custom:selector    0xdea867fa
    /// @custom:signature   Unresolved_dea867fa(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dea867fa(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_c24c6228 = (address(arg0)) | (uint96(unresolved_c24c6228));
        emit Event_f611fec7(0x40, address(arg0), 0x09, 0x73666f78546f6b656e0000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x704b6c02
    /// @custom:signature   Unresolved_704b6c02(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_704b6c02(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), "Invalid");
        emit Event_101b8081(address(unresolved_f851a440), address(arg0));
        unresolved_f851a440 = (address(arg0)) | (uint96(unresolved_f851a440));
    }
    
    /// @custom:selector    0x18fd8424
    /// @custom:signature   Unresolved_18fd8424(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_18fd8424(address arg0) public view {
        require(arg0 == (address(arg0)));
        require(address(unresolved_238ac933) == (address(arg0)), "Not signer");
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
    
    /// @custom:selector    0xe5245a8f
    /// @custom:signature   Unresolved_e5245a8f(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e5245a8f(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_06f390b1 = (address(arg0)) | (uint96(unresolved_06f390b1));
        emit Event_f611fec7(0x40, address(arg0), 0x0c, 0x73666f7855736474506169720000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xec61e275
    /// @custom:signature   Unresolved_ec61e275(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ec61e275(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xfe560792
    /// @custom:signature   Unresolved_fe560792(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fe560792(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_24e7964a = (address(arg0)) | (uint96(unresolved_24e7964a));
        emit Event_f611fec7(0x40, address(arg0), 0x0c, 0x7374616b696e675661756c740000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), "Invalid");
        emit Event_2d025324(address(unresolved_238ac933), address(arg0));
        unresolved_238ac933 = (address(arg0)) | (uint96(unresolved_238ac933));
    }
    
    /// @custom:selector    0x5577210a
    /// @custom:signature   Unresolved_5577210a(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5577210a(address arg0) public view {
        require(arg0 == (address(arg0)));
        require(address(unresolved_f851a440) == (address(arg0)), "Not admin");
        require(address(unresolved_8da5cb5b) == (address(arg0)), "Not admin");
    }
    
    /// @custom:selector    0xf72f863b
    /// @custom:signature   Unresolved_f72f863b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f72f863b(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_0758d924 = (address(arg0)) | (uint96(unresolved_0758d924));
        emit Event_f611fec7(0x40, address(arg0), 0x09, 0x646578526f757465720000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x6f96e99c
    /// @custom:signature   Unresolved_6f96e99c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6f96e99c(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_96336b30 = (address(arg0)) | (uint96(unresolved_96336b30));
        emit Event_f611fec7(0x40, address(arg0), 0x08, 0x706179546f6b656e000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x460e5e45
    /// @custom:signature   Unresolved_460e5e45(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_460e5e45(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_d7cd3949 = (address(arg0)) | (uint96(unresolved_d7cd3949));
        emit Event_f611fec7(0x40, address(arg0), 0x0c, 0x6465706f7369745661756c740000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x29edcf13
    /// @custom:signature   Unresolved_29edcf13(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_29edcf13(address arg0) public view {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        require(bytes1(storage_map_n[var_a]), "Not operator");
        require(bytes1(storage_map_n[var_a]), "Not operator");
        require(address(unresolved_8da5cb5b) == (address(arg0)), "Not operator");
    }
    
    /// @custom:selector    0x199ca2a7
    /// @custom:signature   Unresolved_199ca2a7(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_199ca2a7(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_2aa84ce6 = (address(arg0)) | (uint96(unresolved_2aa84ce6));
        emit Event_f611fec7(0x40, address(arg0), 0x0f, 0x736574746c656d656e745661756c740000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_8da5cb5b = 0 | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
    }
}