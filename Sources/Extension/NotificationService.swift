//
//  NotificationService.swift
//  Extension
//
//  Created by NullSilck on 2026/10/15.
//

import Foundation

/// 通知服务命名空间的类型别名
public typealias NS = NotificationService

/// 提供通知相关的常量和功能
public enum NotificationService {}

public extension NotificationService {
    /// 默认通知数据的键名（`"value"`）
    ///
    /// 用于从通知的 `userInfo` 字典中获取默认数据
    static let defaultKey: String = "value"
}

/// 提供通知发送、订阅及数据访问功能
public extension NotificationService {
    /// 发送不携带附加数据的通知
    ///
    /// - Parameter name: 要发送的通知名称
    static func post(_ name: Notification.Name) {
        NotificationCenter.default.post(name: name, object: nil)
    }

    /// 发送携带附加数据的通知
    ///
    /// 附加数据通过默认键 `defaultKey` 存储在通知的 `userInfo` 字典中
    ///
    /// - Parameters:
    ///   - name: 要发送的通知名称
    ///   - value: 要随通知传递的数据
    static func post<T>(_ name: Notification.Name, _ value: T) {
        NotificationCenter.default.post(name: name, object: nil, userInfo: [defaultKey: value])
    }

    /// 创建指定通知的 Combine 发布者
    ///
    /// 当指定名称的通知发送时，发布者会发出对应的通知对象
    ///
    /// - Parameter name: 要监听的通知名称
    /// - Returns: 用于订阅通知事件的 `NotificationCenter.Publisher`
    static func `for`(_ name: Notification.Name) -> NotificationCenter.Publisher {
        return NotificationCenter.default.publisher(for: name)
    }
}

/// 为通知发布者输出的通知对象提供便捷的数据访问属性
public extension NotificationCenter.Publisher.Output {
    ///
    /// 获取通知携带的附加数据
    ///
    /// 从 `userInfo` 字典中读取默认键 `NS.defaultKey` 对应的值
    ///
    /// - Returns: 通知携带的数据；如果不存在则返回 `nil`
    var value: Any? {
        self.userInfo?[NS.defaultKey]
    }
}
