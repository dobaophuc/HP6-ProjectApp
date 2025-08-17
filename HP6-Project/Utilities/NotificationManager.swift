//
//  NotificationManager.swift
//  HP6-Project
//
//  Created by ho on 10/8/25.
//

import Foundation
import UserNotifications

// Sử dụng final class để ngăn chặn việc kế thừa không mong muốn và cải thiện hiệu suất.
final class NotificationManager {
    
    // Tạo một instance duy nhất (singleton) để toàn bộ ứng dụng có thể truy cập mà không cần tạo đối tượng mới mỗi lần.
    static let shared = NotificationManager()
    private init() {} // Private init để ngăn việc tạo instance từ bên ngoài
    
    // Yêu cầu quyền gửi thông báo từ người dùng.
    // Nên được gọi khi ứng dụng khởi động.
    func requestAuthorization() {
        // Lấy trung tâm thông báo hiện tại của hệ thống.
        let center = UNUserNotificationCenter.current()
        
        // Yêu cầu quyền để hiển thị alert (biểu ngữ), badge (số trên icon), và sound (âm thanh).
        center.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if let error = error {
                // Xử lý lỗi nếu có (ví dụ: in ra console để debug).
                print("Lỗi khi yêu cầu quyền thông báo: \(error.localizedDescription)")
            }
        }
    }
    
    // Lên lịch một thông báo cục bộ cho một công việc cụ thể.
    // Thông báo sẽ được kích hoạt vào lúc 00:00 của ngày công việc đến hạn.
    // - Parameter task: Công việc cần lên lịch thông báo.
    func scheduleNotification(for task: Task) {
        let center = UNUserNotificationCenter.current()
            
        // 1. Tạo nội dung cho thông báo
        let content = UNMutableNotificationContent()
        content.title = "Nhắc nhở công việc!"
        content.subtitle = task.title
        content.body = "Hôm nay là hạn cuối để hoàn thành công việc này. Đừng quên nhé!"
        content.sound = .default // Sử dụng âm thanh thông báo mặc định
            
        // 2. Tạo thời điểm kích hoạt (Trigger)
        // Chúng ta muốn thông báo được gửi vào 0h00 của ngày dueDate.
        var dateComponents = Calendar.current.dateComponents([.year, .month, .day], from: task.dueDate)
        dateComponents.hour = 0
        dateComponents.minute = 0
            
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)
            
        // 3. Tạo yêu cầu (Request) với một định danh duy nhất
        // Sử dụng ID của task làm định danh để có thể tìm và hủy nó sau này.
        let request = UNNotificationRequest(identifier: task.id.uuidString, content: content, trigger: trigger)
            
        // 4. Thêm yêu cầu vào trung tâm thông báo
        center.add(request) { error in
            if let error = error {
                print("Không thể lên lịch thông báo cho task \(task.id): \(error.localizedDescription)")
            } else {
                print("Đã lên lịch thông báo thành công cho task: \(task.title)")
            }
        }
    }
    
    func cancelNotification(for taskID: UUID) {
            let center = UNUserNotificationCenter.current()
            
            // Chuyển đổi UUID thành chuỗi để làm định danh.
            let identifier = taskID.uuidString
            
            // Hủy các yêu cầu thông báo đang chờ có định danh trùng khớp.
            center.removePendingNotificationRequests(withIdentifiers: [identifier])
            
            print("Đã cố gắng hủy thông báo có ID: \(identifier)")
    }
}
