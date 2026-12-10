//
//  UUID.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

import CryptoKit
import Foundation

/// 根据给定数据生成内容标识符。
///
/// 使用 SHA-256 对数据进行哈希，并取其前 16 个字节构造 UUID
/// 相同的数据始终生成相同的 UUID
///
/// - Parameter data: 用于生成标识符的原始数据
/// - Returns: 根据数据内容生成的 UUID
///
/// - Note: 该方法生成的是基于内容的确定性标识符，而非随机 UUID
public extension UUID {
    static func contentIdentifier(for data: Data) -> UUID {
        let bytes = Array(SHA256.hash(data: data))
        return UUID(uuid: (
            bytes[0], bytes[1], bytes[2], bytes[3],
            bytes[4], bytes[5], bytes[6], bytes[7],
            bytes[8], bytes[9], bytes[10], bytes[11],
            bytes[12], bytes[13], bytes[14], bytes[15]
        ))
    }
}
