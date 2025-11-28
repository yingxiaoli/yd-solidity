// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0; // 指定编译器版本范围 | Specify compiler version range

import "hardhat/console.sol"; // 引入 Hardhat 的调试输出工具 | Import Hardhat console for debugging

contract Hello {
    // 对外公开的问候语状态变量 | Public greeting state variable
    string public greeting;

    constructor() {
        // 在部署时初始化默认问候语 | Initialize default greeting on deployment
        greeting = "Hello, World!";
        // 通过 Hardhat 控制台输出一条调试日志 | Output debug log via Hardhat console
        console.log("1111");
    }

    function setGreeting(string memory _greeting) public {
        // 更新存储在链上的问候语 | Update the greeting stored on-chain
        greeting = _greeting;
    }

    function say() public view returns (string memory) {
        // 读取当前的问候语并返回 | Read and return the current greeting
        return greeting;
    }
}
