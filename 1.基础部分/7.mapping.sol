// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;

contract map_demo {
    mapping(address => string) addr_names;

    constructor() {
        addr_names[msg.sender] = "laoyuan";
    }

    function setNames(string memory _name) public {
        addr_names[msg.sender] = _name;
    }

    function getNames() public view returns (string memory) {
        return addr_names[msg.sender];
    }
}

// mapping(key的类型 => 值的类型) maping名字;
// mapping(address => string) addr_names;

// mapping(address => mapping(address => string)) addr_names;

// var s = {
//     a:{
//         b:1
//     }
// }
