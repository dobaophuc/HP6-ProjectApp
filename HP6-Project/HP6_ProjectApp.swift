//
//  HP6_ProjectApp.swift
//  HP6-Project
//
//  Created by ho on 29/6/25.
//

import SwiftUI
import UserNotifications // 1. Import framework

@main
struct HP6_ProjectApp: App {
    
    @StateObject private var colorSchemeManager = ColorSchemeManager()
    // 2. Thêm hàm init() để thực thi logic khi ứng dụng khởi chạy
    init() {
        // Gọi hàm yêu cầu quyền thông qua singleton NotificationManager.
        NotificationManager.shared.requestAuthorization()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(colorSchemeManager)
                .preferredColorScheme(colorSchemeManager.getPreferredColorScheme())
        }
    }
}

