// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

/**
 * unchecked 使用示例
 * - Solidity 0.8+ 默认对算术溢出/下溢做安全检查并 revert
 * - unchecked 可关闭该检查，常用于已知安全的循环计数或需要兼容旧逻辑时节省 gas
 */
contract UncheckedDemo {
    // 对比：安全加法（默认带溢出检查）
    function safeAdd(uint256 a, uint256 b) external pure returns (uint256) {
        return a + b; // 溢出会 revert
    }

    // 关闭检查的加法：溢出会回绕，不会 revert
    function wrapAdd(uint256 a, uint256 b) external pure returns (uint256) {
        unchecked {
            return a + b; // 溢出时回绕，行为与 0.8 前一致
        }
    }

    // 示例：已知循环范围安全时，用 unchecked 自增节省 gas
    function sumArray(uint256[] calldata arr) external pure returns (uint256 total) {
        for (uint256 i = 0; i < arr.length; ) {
            total += arr[i];
            unchecked { i++; } // i 不会溢出到 2^256-1，关闭检查省 gas
        }
    }
}
