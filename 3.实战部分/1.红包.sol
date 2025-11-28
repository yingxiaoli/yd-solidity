// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

contract RedPacket {
    //定义一个发红包主题
    address payable public yideng;
    //定义一个红包金额
    uint256 public totalAmount;
    //是否等额
    bool isEqual;
    //红包的数量
    uint256 public count;
    //是否领取过红包
    mapping(address => bool) isGrabbed;

    constructor(uint256 c, bool _isEqual) payable {
        require(msg.value > 0, "amount must > 0");
        yideng = payable(msg.sender);
        count = c;
        isEqual = _isEqual;
        totalAmount = msg.value;
    }

    //合约本身他就具有1个 余额
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    //领取红包
    function grabRedPacket() public {
        //当前红包是不是领完了
        require(count > 0, "count must > 0");
        //你是不是领过这个红包
        require(!isGrabbed[msg.sender], "you have grabbed");
        //红包的金额还够不够
        require(totalAmount > 0, "totalAmount must > 0");

        isGrabbed[msg.sender] = true;
        //当前的红包只有1个人可以领取的话
        if (count == 1) {
            // 当前和合约交互的钱包地址是谁
            //发红包的人也可以抢红包
            payable(msg.sender).transfer(totalAmount);
        } else {
            //如果不是等额的红包 计算一个10以内的随机数
            uint256 random = (uint256(
                keccak256(
                    abi.encodePacked(
                        msg.sender,
                        yideng,
                        count,
                        totalAmount,
                        block.timestamp
                    )
                )
            ) % 8) + 1;
            //准备发红包的金额
            uint256 amount = (totalAmount * random) / 10;
            payable(msg.sender).transfer(amount);
            //红包总金额减掉要发的红包金额
            totalAmount -= amount;
        }
        count--;
    }
}
