// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

interface IYideng {
    function setX(uint256 x) external;

    function getX() external view returns (uint256);
}

// 简单实现 IYideng，供调用演示
contract Yideng is IYideng {
    uint256 private x;

    function setX(uint256 _x) external override {
        x = _x;
    }

    function getX() external view override returns (uint256) {
        return x;
    }
}
