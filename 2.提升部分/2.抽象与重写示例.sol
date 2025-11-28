// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

/**
 * 抽象合约 + 虚方法 + 重写 的极简示例
 */
abstract contract AbstractCounter {
    uint256 internal value;

    // 读取当前计数
    function current() public view returns (uint256) {
        return value;
    }

    // 抽象方法：递增方式由子类定义
    function bump() public virtual;
}

// 子类 1：每次 +1
contract StepCounter is AbstractCounter {
    function bump() public override {
        value += 1;
    }
}

// 子类 2：构造时指定步长，每次 +delta
contract StepCounterWithDelta is AbstractCounter {
    uint256 public immutable delta;

    constructor(uint256 _delta) {
        delta = _delta;
    }

    function bump() public override {
        value += delta;
    }
}

// 子类 3：在父类基础上加上限，演示 super + 覆盖
contract CappedStepCounter is StepCounter {
    uint256 public constant CAP = 10;

    function bump() public override {
        require(value < CAP, "cap reached");
        super.bump(); // 调用父类逻辑，保持 +1 行为
    }
}
