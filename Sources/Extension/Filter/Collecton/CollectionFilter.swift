//
//  CollectionFilter.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

/// 表示基于集合元素的筛选选项
///
/// 支持特殊筛选选项和普通集合元素两种类型
///
/// - special: 特殊筛选选项，例如全部、无和未知
/// - element: 集合中的普通筛选元素
public enum CollectionFilter<Element: HasFilter>: Filter {
    case special(FilterOption)
    case element(Element)
}

public extension CollectionFilter {
    /// 筛选选项本身作为唯一标识符
    var id: Self {
        self
    }
}

public extension CollectionFilter {
    /// 比较两个集合筛选选项是否相等
    ///
    /// 特殊筛选选项通过标识符进行比较, 普通集合元素通过元素自身的相等性进行比较
    /// 特殊筛选选项与普通集合元素始终不相等
    ///
    /// - Parameters:
    ///   - lhs: 左侧筛选选项
    ///   - rhs: 右侧筛选选项
    /// - Returns: 两个筛选选项是否相等
    static func == (lhs: CollectionFilter<Element>, rhs: CollectionFilter<Element>) -> Bool {
        switch (lhs, rhs) {
        case (.special(let lhs), .special(let rhs)): lhs.id == rhs.id
        case (.element(let lhs), .element(let rhs)): lhs == rhs
        default: false
        }
    }
}

public extension CollectionFilter {
    /// 将筛选选项的类型和内容组合到哈希值中
    ///
    /// 使用不同的类型标记区分特殊筛选选项和普通集合元素
    ///
    /// - Parameter hasher: 用于组合筛选选项哈希值的哈希器
    func hash(into hasher: inout Hasher) {
        switch self {
        case .special(let option):
            hasher.combine(0)
            hasher.combine(option.id)
        case .element(let element):
            hasher.combine(1)
            hasher.combine(element)
        }
    }
}

public extension Collection where Element: HasFilter {
    /// 获取包含全部选项的筛选列表
    ///
    /// 列表首先包含 `All` 特殊选项, 随后包含枚举的全部可用元素
    var allCasesWithAll: [CollectionFilter<Element>] {
        allCases([FilterOption.all])
    }

    /// 获取包含未知选项的筛选列表
    ///
    /// 列表首先包含 `None` 特殊选项,随后包含枚举的全部可用元素
    var allCasesWithNone: [CollectionFilter<Element>] {
        allCases([FilterOption.none])
    }

    /// 获取包含未知选项的筛选列表
    ///
    /// 列表首先包含 `Unknown` 特殊选项, 随后包含枚举的全部可用元素
    var allCasesWithUnkown: [CollectionFilter<Element>] {
        allCases([FilterOption.unknown])
    }

    /// 根据指定的特殊选项生成完整的筛选列表
    ///
    /// 特殊筛选选项排列在列表前面,枚举的全部可用元素排列在其后
    ///
    /// - Parameter specials: 需要添加到筛选列表前面的特殊选项
    /// - Returns: 包含特殊选项和全部枚举元素的筛选列表
    func allCases(_ specials: [FilterOption]) -> [CollectionFilter<Element>] {
        specials.map { .special($0) } + map { .element($0) }
    }
}
