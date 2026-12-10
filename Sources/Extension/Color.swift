//
//  Color.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

import SwiftUI

public extension Color {
    ///
    /// 次级系统背景颜色
    ///
    /// 对应 UIKit 的 `UIColor.secondarySystemBackground`, 根据当前系统外观自动适配颜色
    static let secondarySystemBackground: Color = .init(uiColor: UIColor.secondarySystemBackground)
    ///
    /// 第三级系统背景颜色
    ///
    /// 对应 UIKit 的 `UIColor.tertiarySystemBackground`, 根据当前系统外观自动适配颜色
    static let tertiarySystemBackground: Color = .init(uiColor: UIColor.tertiarySystemBackground)
    ///
    /// 第三级系统填充颜色
    ///
    /// 对应 UIKit 的 `UIColor.tertiarySystemFill`, 用于需要较低视觉强调程度的填充区域
    static let tertiarySystemFill: Color = .init(uiColor: UIColor.tertiarySystemFill)

    /// 根据指定的颜色外观获取应用背景颜色
    ///
    /// 浅色模式下使用次级系统背景颜色, 深色模式下使用黑色
    ///
    /// - Parameter scheme: 当前颜色外观模式
    /// - Returns: 对应外观模式下的应用背景颜色
    static func appBackgroud(_ scheme: ColorScheme) -> Color {
        scheme == .light ? Color.secondarySystemBackground : .black
    }
}
