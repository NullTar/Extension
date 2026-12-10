//
//  NumberConstant.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

/// 定义整数常量的生成规则
///
/// 用于为遵循该协议的类型提供统一的整数常量转换接口, 使不同数值类型能够根据自身类型生成对应的整数常量
public protocol NumberConstants {
    static func constantByInteger(_ value: Int) -> Self
}

/// 通过 `integerConstant(_:)` 将整数转换为遵循协议的具体类型, 使不同数值类型能够复用统一的常量定义
public extension NumberConstants {
    static var one: Self {
        constantByInteger(1)
    }

    static var two: Self {
        constantByInteger(2)
    }

    static var three: Self {
        constantByInteger(3)
    }

    static var four: Self {
        constantByInteger(4)
    }

    static var five: Self {
        constantByInteger(5)
    }

    static var six: Self {
        constantByInteger(6)
    }

    static var seven: Self {
        constantByInteger(7)
    }

    static var eight: Self {
        constantByInteger(8)
    }

    static var nine: Self {
        constantByInteger(9)
    }

    static var ten: Self {
        constantByInteger(10)
    }
}

public extension NumberConstants where Self: BinaryFloatingPoint {
    static func constantByInteger(_ value: Int) -> Self {
        Self(value)
    }
}

public extension NumberConstants where Self: FixedWidthInteger {
    static func constantByInteger(_ value: Int) -> Self {
        Self(value)
    }
}

/// 使 `Int` 支持整数常量
extension Int: NumberConstants {}
extension Int8: NumberConstants {}
extension Int16: NumberConstants {}
extension Int32: NumberConstants {}
extension Int64: NumberConstants {}

// MARK: - Unsigned Integers

extension UInt: NumberConstants {}
extension UInt8: NumberConstants {}
extension UInt16: NumberConstants {}
extension UInt32: NumberConstants {}
extension UInt64: NumberConstants {}

// MARK: - Floating-Point Numbers

extension Float: NumberConstants {}
extension Float16: NumberConstants {}
extension Double: NumberConstants {}
