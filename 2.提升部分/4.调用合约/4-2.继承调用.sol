// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

contract Loayuan {
    event Log(string msg);

    function hello() public {
        emit Log("Yideng");
    }
}

//继承的写法
contract test is Loayuan {
    function callParentSuper() public {
        super.hello();
        // Loayuan.hello();
    }
}
