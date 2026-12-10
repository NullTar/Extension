//
//  Image.swift
//  Extension
//
//  Created by NullSilck on 2026/11/19.
//
import SwiftUI

public extension Image {
    /// 使用图像数据创建 SwiftUI 图像
    ///
    /// 通过 `UIImage` 将图像数据解码为图像实例
    /// 如果数据无法解码为有效图像，则初始化失败并返回 `nil`
    ///
    /// - Parameter data: 用于创建图像的二进制数据
    init?(_ data: Data) {
        guard let uiImage = UIImage(data: data) else {
            return nil
        }
        self.init(uiImage: uiImage)
    }
}
