//
//  Coin.swift
//  Extension
//
//  Created by NullSilck on 2026/10/30.
//
import SwiftUI

/// 表示二选一的硬币结果
///
/// 遵循 `EnumerationFilterElement`，可用于枚举筛选选项
public enum Coin: Int, CaseIterable, EnumerationFilterElement {
    case yes = 1, no = 2
}
