//
//  Json.swift
//  Extension
//
//  Created by NullSilck on 2026/10/11.
//

import Foundation

/// 提供 JSON 编码与解码工具
///
/// 用于创建 `JSONEncoder` 和 `JSONDecoder` 实例, 方便统一处理 JSON 数据的序列化与反序列化
public enum Json {
    /// 创建 JSON 编码器
    static var encoder: JSONEncoder {
        JSONEncoder()
    }

    /// 创建 JSON 解码器
    static var decoder: JSONDecoder {
        JSONDecoder()
    }
}

public extension Json {
    /// 将可编码对象转换为 JSON 数据
    ///
    /// - Parameters:
    ///   - value: 遵循 `Encodable` 协议的待编码对象
    ///   - pretty: 是否使用格式化输出，默认为 `true`
    /// - Returns: 编码成功且生成的数据非空时返回 `Data`，否则返回 `nil`
    ///
    /// - Note: 编码过程中发生错误时返回 `nil`，不抛出异常
    static func encode<T: Encodable>(_ value: T, pretty: Bool = true) -> Data? {
        if pretty {
            encoder.outputFormatting = .prettyPrinted
        }
        do {
            let data = try encoder.encode(value)
            if !data.isEmpty {
                return data
            }
            return nil
        } catch {
            return nil
        }
    }

    /// 将 JSON 数据转换为指定类型的对象
    ///
    /// - Parameters:
    ///   - type: 目标解码类型，必须遵循 `Decodable` 协议
    ///   - data: 待解码的 JSON 数据
    /// - Returns: 解码成功时返回对应类型的对象，否则返回 `nil`
    ///
    /// - Note: 当输入数据为空或解码过程中发生错误时，返回 `nil`，不抛出异常
    static func decode<T: Decodable>(_ type: T.Type, from data: Data) -> T? {
        if data.isEmpty {
            return nil
        }
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            return nil
        }
    }
}
