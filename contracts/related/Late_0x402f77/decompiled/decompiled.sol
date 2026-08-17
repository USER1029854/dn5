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
    uint256 public constant unresolved_aaef5342 = 103133414423017072701071132072963730323005471568330755226232105041893553345273;
    uint256 public constant unresolved_0873c6ec = 10000;
    
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_e;
    address public unresolved_8da5cb5b;
    address public unresolved_79502c55;
    address public unresolved_1f0c57fc;
    bytes32 store_g;
    uint256 public unresolved_978bbdb9;
    bytes32 store_d;
    
    event Event_224e0ee3();
    event Event_d454afe6();
    event Event_89b8aa6a();
    error CustomError_00000000();
    event Event_208f1b46();
    event Event_8be0079c();
    
    /// @custom:selector    0xad8f3467
    /// @custom:signature   Unresolved_ad8f3467(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ad8f3467(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_1f0c57fc = (address(arg0)) | (uint96(unresolved_1f0c57fc));
        emit Event_d454afe6(address(arg0));
    }
    
    /// @custom:selector    0x35f532b1
    /// @custom:signature   Unresolved_35f532b1(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_35f532b1(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(arg0 == (bytes1(arg0)));
        require(!arg5 > 0xffffffffffffffff);
        require(!(arg5) > 0xffffffffffffffff);
        require(0x02 - store_d, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!(block.timestamp > arg4), "Already completed");
        require(arg2 > 0, "Already completed");
        require(bytes1(arg0) > 0, "Already completed");
        var_b = bytes1(arg0);
        var_b = arg1;
        require(!(bytes1(storage_map_e[var_b])), "Already completed");
        require(!0x402f771ece7479839224e8ad5fdd87f972a43893 == address(this));
        require(!block.chainid == 0x38);
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_238ac933(var_s); // staticcall
        var_n = var_n + (uint248(ret0.length + 0x1f));
        require(!(((var_n + ret0.length) - var_n) < 0x20), "Invalid signature");
        require(var_n.length == (address(var_n.length)), "Invalid signature");
        var_n = var_n + (0x20 + (((0x1f + (arg5)) / 0x20) * 0x20));
        var_r = msg.data[36:36];
        require(0x41 - var_n.length, "Invalid signature");
        require(!(var_v > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "Invalid signature");
        require(!(0x03 > 0x03), "Invalid signature");
        require(0x03, "Invalid signature");
        require(0 == (address(var_n.length)), "Invalid signature");
        var_x = 0x20;
        var_y = 0x11;
        var_z = 0x496e76616c6964207369676e6174757265000000000000000000000000000000;
        var_b = bytes1(arg0);
        var_b = arg1;
        var_c = keccak256(var_b);
        storage_map_e[var_b] = 0x01 | (uint248(storage_map_e[var_b]));
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_96336b30(var_x); // staticcall
        var_n = var_n + (uint248(ret0.length + 0x1f));
        require(!((var_n + ret0.length) - var_n) < 0x20);
        require(var_n.length == (address(var_n.length)));
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_57d42594(var_y); // staticcall
        var_n = var_n + (uint248(ret0.length + 0x1f));
        require(!((var_n + ret0.length) - var_n) < 0x20);
        require(var_n.length == (address(var_n.length)));
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_0758d924(var_z); // staticcall
        var_n = var_n + (uint248(ret0.length + 0x1f));
        require(!(((var_n + ret0.length) - var_n) < 0x20), CustomError_5274afe7());
        require(var_n.length == (address(var_n.length)), CustomError_5274afe7());
        require(!(address(var_n.length)), CustomError_5274afe7());
        require(!(!address(var_n.length)), CustomError_5274afe7());
        require(address(var_n.length), CustomError_5274afe7());
        var_b = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_w = address(msg.sender);
        uint256 var_ac = address(this);
        uint256 var_ad = arg2;
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_23b872dd(var_w, var_ac, var_ad); // call
        require(success & (var_b == 0x01), CustomError_5274afe7());
        var_n = var_n;
        var_b = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_w = address(var_n.length);
        var_ac = arg2;
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_095ea7b3(var_w, var_ac, var_ad); // call
        require(success & (var_b == 0x01));
        var_n = var_n + 0x60;
        uint256 var_al = address(this);
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_70a08231(var_al); // staticcall
        var_n = var_n + (uint248(ret0.length + 0x1f));
        require(!((var_n + ret0.length) - var_n) < 0x20);
        require(!0x012c > (block.timestamp + 0x012c));
        uint256 var_an = arg2;
        require(address(var_n.length).code.length);
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_5c11d795(var_an); // call
        var_an = address(this);
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_70a08231(var_an); // staticcall
        var_n = var_n + (uint248(ret0.length + 0x1f));
        require(!((var_n + ret0.length) - var_n) < 0x20);
        require(!(var_n.length - var_n.length) > var_n.length);
        require((var_n.length - var_n.length) > 0);
        require((unresolved_978bbdb9 == ((unresolved_978bbdb9 * (var_n.length - var_n.length)) / (var_n.length - var_n.length))) | (!var_n.length - var_n.length));
        require(0x2710);
        require(!((var_n.length - var_n.length) - ((unresolved_978bbdb9 * (var_n.length - var_n.length)) / 0x2710)) > (var_n.length - var_n.length));
        require((var_n.length - var_n.length) - ((unresolved_978bbdb9 * (var_n.length - var_n.length)) / 0x2710) > 0);
        var_b = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_w = address(var_n.length);
        var_ac = (var_n.length - var_n.length) - ((unresolved_978bbdb9 * (var_n.length - var_n.length)) / 0x2710);
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_095ea7b3(var_w, var_ac, var_ad); // call
        require(success & (var_b == 0x01));
        var_n = var_n + 0x60;
        var_ah = msg.data[4:68];
        var_as = msg.sender;
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_70a08231(var_as); // staticcall
        var_n = var_n + (uint248(ret0.length + 0x1f));
        require(!((var_n + ret0.length) - var_n) < 0x20);
        require(!0x012c > (block.timestamp + 0x012c));
        var_aq = (var_n.length - var_n.length) - ((unresolved_978bbdb9 * (var_n.length - var_n.length)) / 0x2710);
        uint256 var_ay = 0;
        require(address(var_n.length).code.length);
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_5c11d795(var_aq); // call
        var_aq = msg.sender;
        (bool success, bytes memory ret0) = address(var_n.length).Unresolved_70a08231(var_aq); // staticcall
        var_n = var_n + (uint248(ret0.length + 0x1f));
        require(!((var_n + ret0.length) - var_n) < 0x20);
        require(!(var_n.length - var_n.length) > var_n.length);
        require((var_n.length - var_n.length) > 0);
        emit Event_224e0ee3(msg.sender, bytes1(arg0), arg1, arg2, var_n.length - var_n.length, (unresolved_978bbdb9 * (var_n.length - var_n.length)) / 0x2710, var_n.length - var_n.length);
        (bool success, bytes memory ret0) = address(unresolved_79502c55).Unresolved_96336b30(var_ay); // staticcall
        require(!(!success) & (0));
        var_n = var_n;
        if (success & ((!ret0.length) & (address(var_n.length).code.length > 0))) {
        }
        require(!bytes1(!success));
        var_n = var_n;
        require(success & ((!ret0.length) & (address(var_n.length).code.length > 0)), CustomError_5274afe7());
        var_bh = 0x0d;
        require(!(0x03 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x03 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x03 > 0x03), CustomError_d78bce0c());
        require(0, CustomError_d78bce0c());
        var_n = var_n + 0x20;
        require(var_c);
        if (address(var_bm)) {
        }
        (bool success, bytes memory ret0) = address(unresolved_79502c55 / 0x01).Unresolved_238ac933(var_bh); // staticcall
    }
    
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
    
    /// @custom:selector    0x45596e2e
    /// @custom:signature   Unresolved_45596e2e(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_45596e2e(uint256 arg0) public payable {
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(arg0 > 0x0bb8), "Fee too high");
        unresolved_978bbdb9 = arg0;
        emit Event_208f1b46(arg0);
    }
    
    /// @custom:selector    0x0384a789
    /// @custom:signature   Unresolved_0384a789(address arg0, bool arg1, uint256 arg2) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_0384a789(address arg0, bool arg1, uint256 arg2) public view returns (bool) {
        require(arg0 == (address(arg0)));
        require(arg1 == (bytes1(arg1)));
        address var_b = arg0;
        var_b = arg1;
        var_b = arg2;
        return !(!bytes1(storage_map_e[var_b]));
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
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0x5472616465526571756972656d656e745661756c740000000000000000000015 == 0xff, CustomError_b3512b0c());
        require(bytes1(store_g), CustomError_b3512b0c());
        require(bytes1(store_g) - ((store_g >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_g >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_g), CustomError_b3512b0c());
        require(bytes1(store_g) - ((store_g >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_g >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_g >> 0x01), CustomError_b3512b0c());
        var_a = 0x01;
        require((0x20 + var_c) + (store_g >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, block.chainid, address(this), 0, (((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, var_c.length, var_c.length, var_c.length);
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
}