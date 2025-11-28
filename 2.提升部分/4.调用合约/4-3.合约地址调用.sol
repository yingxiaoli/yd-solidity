// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

interface IYideng {
    function setX(uint256 x) external;

    function getX() external view returns (uint256);
}

contract CallContract {
    function callSetX(address _Address, uint256 x) external {
        IYideng(_Address).setX(x);
    }

    function callGetX(IYideng _Address) external view returns (uint256 x) {
        x = _Address.getX();
    }

    function callGetX2(address _Address) external view returns (uint256 x) {
        IYideng oc = IYideng(_Address);
        return oc.getX();
    }
}
