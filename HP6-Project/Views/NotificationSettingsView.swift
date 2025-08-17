//
//  NotificationSettingsView.swift
//  HP6-Project
//
//  Created by ho on 10/8/25.
//

import SwiftUI

struct NotificationSettingsView: View {
    
    // Binding để kết nối với state của view cha (AddTaskView)
    @Binding var isNotificationEnabled: Bool
    @Binding var notificationDate: Date
    
    var body: some View {
        Section(header: Text("Thông báo")) {
            // Toggle để bật/tắt tính năng thông báo
            Toggle("Nhận thông báo", isOn: $isNotificationEnabled.animation())
            
            // Nếu người dùng bật thông báo, hiển thị DatePicker
            if isNotificationEnabled {
                DatePicker(
                    "Thời gian nhắc nhở",
                    selection: $notificationDate,
                    displayedComponents: [.date, .hourAndMinute] // Cho phép chọn cả ngày và giờ
                )
            }
        }
    }
}

// Preview để kiểm tra giao diện
struct NotificationSettingsView_Previews: PreviewProvider {
    static var previews: some View {
        // Tạo các state giả để preview
        @State var isEnabled = true
        @State var date = Date()
        
        Form {
            NotificationSettingsView(
                isNotificationEnabled: $isEnabled,
                notificationDate: $date
            )
        }
    }
}
