// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;

contract payable_demo {
    uint256 public balance;

    address payable public owner;

    //部署合约这个人 类型转换
    constructor() {
        //部署这个合约的时候 管理给我了么
        owner = payable(msg.sender);
    }

    function deposit() public payable {
        //存钱 用户实际传递过来的金额
        balance += msg.value;
    }

    //算法 帮他赚5%-8%收益
    //aave uniswap compound yearn.finance sushi dydx curve
    //谁存的钱谁才能取
    function withdraw(uint256 amount, address _to) public {
        //你收取1%-3%的服务费

        //取钱 只能合约拥有者取钱 你得是管理元
        require(msg.sender == owner, "only owner can withdraw");

        //余额不足
        require(amount <= balance, "insufficient balance");

        //给用户转账
        // owner.transfer(amount);
        payable(_to).transfer(amount);

        balance -= amount;
    }
}
