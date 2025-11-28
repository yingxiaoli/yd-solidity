// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

interface animalEat {
    function eat() external returns (uint256);
}

//实现这个接口
contract interface_demo is animalEat {
    function eat() external pure override returns (uint256) {
        return 100;
    }
}
