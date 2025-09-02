//
//  ColorSchemeManager.swift
//  HP6-Project
//
//  Created by ho on 2/9/25.
//

import SwiftUI


@MainActor
class ColorSchemeManager: ObservableObject {
    
    // Sử dụng @AppStorage để lưu trạng thái bật/tắt chế độ tối.
    // Mặc định là false (tức là chế độ sáng).
    @AppStorage("isDarkMode") var isDarkMode: Bool = false

    // Hàm này trả về ColorScheme tương ứng cho view modifier
    func getPreferredColorScheme() -> ColorScheme? {
        return isDarkMode ? .dark : .light
    }
}

