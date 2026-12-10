//
//  HasFilter.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

/// 定义筛选元素所需遵循的协议组合
///
/// 要求筛选元素支持相等性比较、哈希运算和唯一标识, 可用于筛选选项的比较、集合存储及身份识别
public typealias Filter = Equatable & Hashable & Identifiable

/// 定义支持筛选功能的元素
///
/// 要求遵循类型支持哈希运算, 以便作为集合筛选器的元素进行比较和存储
public protocol HasFilter: Hashable {}
