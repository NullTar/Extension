//
//  EnumerationFilter.swift
//  Extension
//
//  Created by NullSilck on 2026/10/27.
//

import SwiftUI

/// 表示基于枚举元素的筛选选项
///
/// 支持特殊筛选选项和普通枚举元素两种类型
///
/// - special: 特殊筛选选项，例如全部、无和未知
/// - consuming: 普通枚举筛选元素
public enum EnumerationFilter<Element: EnumerationFilterElement>: Filter {
    /// 特殊筛选选项
    case special(FilterOption)
    /// 普通枚举筛选元素
    case consuming(Element)
}

public extension EnumerationFilter {
    /// 筛选选项的唯一标识符
    ///
    /// 特殊筛选选项使用 `FilterOption` 的标识符, 普通枚举筛选元素使用对应元素的标识符
    var id: Int {
        switch self {
        case .special(let option): option.id
        case .consuming(let element): element.id
        }
    }
}

public extension EnumerationFilter {
    /// 比较两个筛选选项是否相等
    ///
    /// 只有相同类型的筛选选项才会进行标识符比较, 特殊筛选选项与普通枚举筛选元素始终不相等
    ///
    /// - Parameters:
    ///   - lhs: 左侧筛选选项
    ///   - rhs: 右侧筛选选项
    /// - Returns: 两个筛选选项是否具有相同类型和标识符
    static func == (lhs: EnumerationFilter<Element>, rhs: EnumerationFilter<Element>) -> Bool {
        switch (lhs, rhs) {
        case (.special(let lhs), .special(let rhs)): lhs.id == rhs.id
        case (.consuming(let lhs), .consuming(let rhs)): lhs.id == rhs.id
        default: false
        }
    }
}

public extension EnumerationFilter {
    /// 将筛选选项的类型和标识符组合到哈希值中
    ///
    /// 使用不同的类型标记区分特殊筛选选项和普通枚举元素, 避免两种不同类型的选项仅因标识符相同而产生相同的哈希输入
    ///
    /// - Parameter hasher: 用于组合筛选选项哈希值的哈希器
    func hash(into hasher: inout Hasher) {
        switch self {
        case .special(let option):
            hasher.combine(0)
            hasher.combine(option.id)
        case .consuming(let element):
            hasher.combine(1)
            hasher.combine(element)
        }
    }
}

public extension EnumerationFilter {
    /// 获取包含全部选项的筛选列表
    ///
    /// 列表首先包含 `All` 特殊选项, 随后包含枚举的全部可用元素
    static var allCasesWithAll: [Self] {
        allCases([FilterOption.all])
    }

    /// 获取包含未知选项的筛选列表
    ///
    /// 列表首先包含 `None` 特殊选项,随后包含枚举的全部可用元素
    static var allCasesWithNone: [Self] {
        allCases([FilterOption.none])
    }

    /// 获取包含未知选项的筛选列表
    ///
    /// 列表首先包含 `Unknown` 特殊选项, 随后包含枚举的全部可用元素
    static var allCasesWithUnkown: [Self] {
        allCases([FilterOption.unknown])
    }

    /// 根据指定的特殊选项生成完整的筛选列表
    ///
    /// 特殊筛选选项排列在列表前面,枚举的全部可用元素排列在其后
    ///
    /// - Parameter specials: 需要添加到筛选列表前面的特殊选项
    /// - Returns: 包含特殊选项和全部枚举元素的筛选列表
    static func allCases(_ specials: [FilterOption]) -> [Self] {
        specials.map { .special($0) } + Element.allCases.map { .consuming($0) }
    }
}
