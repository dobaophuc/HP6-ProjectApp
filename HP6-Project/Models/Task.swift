//
//  UserData.swift
//  HP6-Project
//
//  Created by ho on 27/7/25.
//

import Foundation

enum Priority: String, CaseIterable, Identifiable {
    case low = "Thấp"
    case medium = "Trung bình"
    case high = "Cao"
    
    // Tuân thủ Identifiable bằng cách cung cấp một định danh duy nhất cho mỗi case.
    var id: String { self.rawValue }
}

struct Task: Identifiable{
    //id (UUID), title (String), dueDate (Date), isCompleted (Bool).
    let id: UUID          // Định danh duy nhất và không thay đổi cho mỗi công việc.
    var title: String       // Tiêu đề của công việc.
    var isCompleted: Bool   // Trạng thái hoàn thành.
    var dueDate: Date       // Ngày cần hoàn thành công việc.
    var priority: Priority  // Mức độ ưu tiên.
    var notes: String?
    var isOverdue: Bool {
            !isCompleted && dueDate < Date()
        }
    var notificationDate: Date?
    
// Cập nhật initializer để nhận giá trị notificationDate
    init(id: UUID = UUID(), title: String, isCompleted: Bool = false, dueDate: Date, priority: Priority, notes: String? = nil, notificationDate: Date? = nil) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.dueDate = dueDate
        self.priority = priority
        self.notes = notes
        self.notificationDate = notificationDate // Gán giá trị mới
    }
    
static var sampleTasks: [Task] = [
    Task(id: UUID(), title: "Họp nhóm dự án hôm nay", isCompleted: false, dueDate: Date(), priority: .high, notes: "Bàn về roadmap Giai đoạn 2."),
    Task(id: UUID(), title: "Thiết kế giao diện Màn hình chính", isCompleted: true, dueDate: Date(), priority: .high, notes: "Sử dụng Figma.", notificationDate: Date().addingTimeInterval(35400)), //Thông báo trc 1 phút
    Task(id: UUID(),title: "Xây dựng Core Model cho Task", isCompleted: true, dueDate: Date().addingTimeInterval(-86400 * 1), priority: .high),
    Task(id: UUID(),title: "Họp nhóm dự án", isCompleted: false, dueDate: Date(), priority: .medium),
    Task(id: UUID(),title: "Viết báo cáo tuần", isCompleted: false, dueDate: Date().addingTimeInterval(86400 * 1), priority: .low),
    Task(id: UUID(),title: "Sửa lỗi UI trên iPhone 13 Mini", isCompleted: true, dueDate: Date(), priority: .high),
    Task(id: UUID(),title: "Nghiên cứu API thông báo", isCompleted: true, dueDate: Date().addingTimeInterval(86400 * 3), priority: .medium)
        ]
}

