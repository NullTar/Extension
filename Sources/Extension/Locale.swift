//
//  Locale.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

import Foundation

public extension Locale {
    /// 获取指定地区的货币符号
    ///
    /// 使用 `NumberFormatter` 根据地区设置解析对应的货币符号
    ///
    /// - Parameter locale: 地区设置，默认为当前设备的地区设置（`Locale.current`）
    /// - Returns: 对应地区的货币符号，例如 `$`、`€`、`¥`
    ///
    /// - Note: 返回的货币符号取决于地区设置及其对应的货币信息
    static func currencySymbol(_ locale: Locale = .current) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = locale
        return formatter.currencySymbol
    }
}
