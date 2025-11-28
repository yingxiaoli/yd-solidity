// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

/**
 * calldata 学习示例
 * - calldata 参数不可修改、不可直接 push，适合外部函数只读处理
 * - 显示返回原始 selector，演示组合调用数据
 */
contract CalldataDemo {
    // 只读处理 calldata 数组，演示遍历与求和
    function sum(uint256[] calldata nums) external pure returns (uint256 total) {
        for (uint256 i = 0; i < nums.length; i++) {
            total += nums[i];
        }
    }

    // 组合 selector + 参数得到完整 calldata，用于低层调用示例
    function buildCallData(address target, uint256 value) external pure returns (bytes memory) {
        // 计算当前函数的 selector（0xead…），仅用于演示
        bytes4 selector = this.buildCallData.selector;
        // 将 selector 与参数编码成 bytes，便于后续低层 call
        return abi.encodeWithSelector(selector, target, value);
    }

    // 接收任意 calldata，并回显 msg.data，观察原始编码
    function echo(bytes calldata payload) external pure returns (bytes calldata) {
        return payload;
    }
}
