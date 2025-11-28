// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

/**
 * inline assembly 学习示例（Solidity 0.8+）
 * 展示：
 * - 读取与写入 storage
 * - 处理 calldata 与 memory
 * - 简单的 revert 返回
 */
contract AssemblyDemo {
    uint256 public stored;

    // 使用 assembly 读取 calldata，返回 a+b
    function add(uint256 a, uint256 b) external pure returns (uint256 result) {
        assembly {
            // 在栈上直接做加法
            result := add(a, b)
        }
    }

    // 通过 assembly 写入 storage slot
    function set(uint256 newValue) external {
        assembly {
            // slot 0 对应 stored 变量
            sstore(0, newValue)
        }
    }

    // 通过 assembly 读取 storage slot
    function getViaAsm() external view returns (uint256 val) {
        assembly {
            val := sload(0)
        }
    }

    // 通过 assembly 构造返回数据：返回传入的 bytes 的前 32 字节（不足补 0）
    function firstWord(bytes calldata data) external pure returns (bytes32 word) {
        assembly {
            // calldata 头部：data.offset 是起始位置
            word := calldataload(data.offset)
        }
    }

    // 演示 assembly revert，自定义错误消息
    function alwaysRevert() external pure {
        assembly {
            // 将错误字符串放入内存
            mstore(0x00, 0x20) // 偏移
            mstore(0x20, 7)    // 长度
            mstore(0x40, 0x72657665727421) // "revert!" 的 ascii
            revert(0x00, 0x5f) // 0x20 偏移字段 + 0x20 长度字段 + 0x1f padded 数据
        }
    }
}
