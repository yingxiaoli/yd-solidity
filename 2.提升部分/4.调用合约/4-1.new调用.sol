// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

import {Loayuan} from "./Yideng.sol";

contract Import {
    Loayuan yd = new Loayuan();

    function test() public {
        yd.hello();
    }
}
