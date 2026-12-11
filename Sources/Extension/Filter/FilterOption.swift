//
//  FilterOption.swift
//  Extension
//
//  Created by NullSilck on 2026/10/30.
//

import SwiftUI

/// 表示筛选器中的一个选项
///
/// 用于定义筛选选项的唯一标识、图标及显示内容
public struct FilterOption: Identifiable {
    /// 筛选选项的唯一标识符
    public var id: Int
    ///
    /// 筛选选项对应的图标名称
    ///
    /// 使用 SF Symbols 图标名称
    public var icon: String?
    /// 筛选选项的显示内容
    public var displayed: Text?

    /// id 默认使用 .zero 占用
    public init(_ id: Int = .zero, icon: String? = nil, displayed: Text? = nil) {
        self.id = id
        self.icon = icon
        self.displayed = displayed
    }
}

public extension FilterOption {
    /// 表示全部选项
    ///
    /// 使用网格图标，并显示 `All`
    static var all: Self {
        .init(icon: "square.grid.2x2", displayed: .init("All"))
    }

    /// 表示无选项
    ///
    /// 使用减号圆形图标，并显示 `None`
    static var none: Self {
        .init(icon: "minus.circle", displayed: .init("None"))
    }

    /// 表示未知选项
    ///
    /// 使用问号圆形图标，并显示 `Unknown`
    static var unknown: Self {
        .init(icon: "questionmark.circle", displayed: .init("Unknown"))
    }
}
