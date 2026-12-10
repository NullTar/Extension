//
//  URL.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//

import Foundation

public extension URL {
    /// 获取当前 URL 相对于指定基础 URL 的相对路径
    ///
    /// 通过标准化文件 URL 的路径组件，移除基础 URL 对应的路径前缀, 并将剩余路径组件组合为相对路径
    ///
    /// - Parameter base: 用于计算相对路径的基础 URL
    /// - Returns: 当前 URL 相对于基础 URL 的路径
    func relative(to base: URL) -> URL {
        let path = standardizedFileURL.pathComponents
        let basePath = base.standardizedFileURL.pathComponents
        let final = path.dropFirst(basePath.count).joined(separator: "/")
        return URL(string: final)!
    }

    /// 将当前 URL 的路径追加到指定基础 URL
    ///
    /// 根据系统版本选择适用的路径追加 API, 以兼容不同版本的 Apple 平台
    ///
    /// - Parameter base: 用于追加路径的基础 URL
    /// - Returns: 追加当前路径后的 URL
    func appending(to base: URL) -> URL {
        if #available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *) {
            base.appending(path: path)
        } else {
            base.appendingPathComponent(path)
        }
    }
}
