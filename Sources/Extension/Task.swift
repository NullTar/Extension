//
//  Task.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

import Foundation

public extension Task {
    ///
    /// `Task<Void, Never>` 的防抖任务类型别名
    ///
    /// 用于表示不会返回有意义结果，也不会抛出错误的防抖任务
    typealias Debouncer = Task<Void, Never>
}

/// 为 `Task` 提供防抖（Debounce）功能
///
/// 在指定的延迟时间后执行操作。如果任务在延迟期间被取消，则不会执行操作
public extension Task where Success == Never, Failure == Never {
    /// 创建一个具有防抖功能的异步任务
    ///
    /// - Parameters:
    ///   - duration: 延迟执行的时间间隔，单位为秒，默认为 `0.4` 秒
    ///   - action: 延迟结束后执行的操作，必须支持并发安全
    ///
    /// - Returns: 一个可取消的异步任务（`Task<Void, Never>`）
    ///
    /// - Note: 如果任务在延迟期间被取消，将跳过后续操作
    ///
    /// ```swift
    ///     var task: Task.Debouncer?
    ///     func search(_ text: String) {
    ///         task?.cancel()
    ///         task = Task.debouncer {
    ///             print("do search")
    ///         }
    ///     }
    /// ```
    static func debouncer(duration: TimeInterval = 0.4, action: @escaping @Sendable () -> Void) -> Task.Debouncer {
        Task.Debouncer {
            let nanoseconds = UInt64(max(0, duration) * 1_000_000_000)
            try? await Task.sleep(nanoseconds: nanoseconds)
            guard !Task.isCancelled else { return }
            action()
        }
    }
}
