//
//  WeeklyViewModel.swift
//  HP6-Project
//
//  Created by ho on 6/8/25.
//

import SwiftUI

import Foundation
import Combine // Import Combine để sử dụng ObservableObject

class WeeklyViewModel: ObservableObject {
    // @Published sẽ tự động thông báo cho View mỗi khi giá trị thay đổi
    @Published var tasks: [Task] = []
    
    // CÁC THUỘC TÍNH ĐỂ QUẢN LÝ CẢNH BÁO TRONG ỨNG DỤNG
    @Published var shouldShowTodayTasksAlert: Bool = false
    private(set) var todayTasksAlertMessage: String = ""
    
    // Cung cấp số lượng task cho badge trên View
    @Published private(set) var todayTaskCount: Int = 0
    
    // Cung cấp danh sách các công việc của hôm nay
    var todayTasks: [Task] {
        tasks.filter { Calendar.current.isDateInToday($0.dueDate) && !$0.isCompleted }
    }
    init() {
        // Khi ViewModel được khởi tạo, tải dữ liệu mẫu
        loadSampleTasks()
    }
    
    // Hàm xóa công việc và huỷ thông báo tương ứng
    func deleteTask(at offsets: IndexSet) {
        // 1. Lấy ra các công việc sắp bị xóa để có thể truy cập ID của chúng.
        // `offsets.map` sẽ lặp qua từng chỉ số trong IndexSet
        // và trả về một mảng các Task tại các vị trí đó.
        let tasksToDelete = offsets.map { tasks[$0] }
                
        // 2. Hủy thông báo cho từng công việc sắp bị xóa.
        for task in tasksToDelete {
            NotificationManager.shared.cancelNotification(for: task.id)
        }
                
        // 3. Thực hiện việc xóa các công việc khỏi mảng.
        tasks.remove(atOffsets: offsets)
    }
    
    // Hàm thêm một công việc mới
    func addTask(title: String, dueDate: Date, priority: Priority,notes: String? = nil) {
        let newTask = Task(id: UUID(), title: title, isCompleted: false, dueDate: dueDate, priority: priority, notes: notes)
        tasks.append(newTask)
        // Sắp xếp lại công việc theo ngày
        tasks.sort { $0.dueDate < $1.dueDate }
        // Gọi NotificationManager để lên lịch
        //NotificationManager.shared.scheduleNotification(for: newTask)
    }
    
    // Cập nhật trạng thái hoàn thành của một công việc.
    // Nếu hoàn thành, hủy thông báo. Nếu chưa hoàn thành lại, lên lịch lại.
    func toggleCompletion(for task: Task) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        
        tasks[index].isCompleted.toggle()
            
        if tasks[index].isCompleted {
            // Nếu công việc đã hoàn thành, hủy thông báo
            //NotificationManager.shared.cancelNotification(forTaskID: task.id)
        } else {
            // Nếu người dùng "un-check", lên lịch lại thông báo
            NotificationManager.shared.scheduleNotification(for: tasks[index])
        }
    }
        
    // Cập nhật một công việc đã có.
    func updateTask(task: Task) {
        // 1. Hủy thông báo cũ đã được lên lịch cho công việc này.
        //NotificationManager.shared.cancelNotification(for: task.id)
        
        // 2. Lên lịch một thông báo mới với thông tin đã cập nhật.
        // (Chúng ta có thể thêm logic để không lên lịch nếu công việc đã hoàn thành)
        //if !task.isCompleted {
            //NotificationManager.shared.scheduleNotification(for: task)
        //}
        
        // 3. Tìm và cập nhật công việc trong mảng `tasks`.
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
        }
    }
    
    func checkForTodayTasks() {
        // Sử dụng thuộc tính tính toán mới để lấy danh sách
        let tasksForToday = self.todayTasks
        
        // Cập nhật số lượng task cho badge
        self.todayTaskCount = tasksForToday.count
        
        // Nếu không có công việc nào cho hôm nay, không làm gì cả
        guard !tasksForToday.isEmpty else {
            self.todayTasksAlertMessage = "" // Reset message nếu không có task
            return
        }
            
        // Nếu có, định dạng chuỗi thông báo
        var message = "Hôm nay bạn có \(tasksForToday.count) công việc cần hoàn thành:"
        for task in tasksForToday {
            message += "\n- \(task.title)"
        }
            
        // Cập nhật các thuộc tính để View có thể sử dụng
        self.todayTasksAlertMessage = message
        //self.shouldShowTodayTasksAlert = true // Dòng này sẽ kích hoạt alert trong View
    }
    
    private func loadSampleTasks() {
        self.tasks = Task.sampleTasks
    }
}



