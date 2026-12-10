//
//  EnumerationFilterElement.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

/// 定义可用于枚举筛选器的元素
///
/// 继承 `CaseIterable`，提供枚举的全部可用选项；
/// 继承 `Filter`，使枚举能够作为筛选器元素使用
///
/// 默认使用 `EnumerationFilter<Self>` 作为筛选器类型, 并使用 `FilterOption` 作为特殊筛选选项类型
///
/// 要求元素的标识符类型为 `Int`
public protocol EnumerationFilterElement: CaseIterable, Filter where ID == Int {
    /// 对应的枚举筛选器类型
    associatedtype Filter = EnumerationFilter<Self>
    /// 对应的特殊筛选选项类型
    associatedtype Option = FilterOption
}

/// 为原始值类型与标识符类型一致的枚举提供默认标识符实现
public extension EnumerationFilterElement where Self: RawRepresentable, Self.RawValue == Self.ID {
    var id: ID {
        self.rawValue
    }
}
