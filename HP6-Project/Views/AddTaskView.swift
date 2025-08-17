//
//  AddTaskView.swift
//  HP6-Project
//
//  Created by ho on 6/8/25.
//

import SwiftUI

struct AddTaskView: View {
    // Environment để đóng view (sheet)
    @Environment(\.presentationMode) var presentationMode
    
    // Binding đến ViewModel để gọi hàm thêm công việc
    @ObservedObject var viewModel: WeeklyViewModel
    
    // State để lưu trữ dữ liệu người dùng nhập vào
    @State private var title: String = ""
    @State private var dueDate: Date = Date()
    @State private var priority: Priority = .medium
    @State private var notes: String = ""
    
    // Thuộc tính để nhận công việc cần sửa (nếu có)
    let taskToEdit: Task?
    
    // init tùy chỉnh để xử lý cả hai trường hợp: Thêm mới và Chỉnh sửa
    init(viewModel: WeeklyViewModel, taskToEdit: Task? = nil) {
        self.viewModel = viewModel
        self.taskToEdit = taskToEdit
            
        // Nếu là chế độ chỉnh sửa, điền dữ liệu có sẵn vào các State
        if let task = taskToEdit {
            _title = State(initialValue: task.title)
            _dueDate = State(initialValue: task.dueDate)
            _priority = State(initialValue: task.priority)
            _notes = State(initialValue: task.notes ?? "")
        }
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Thông tin công việc")) {
                    TextField("Nhập tiêu đề công việc", text: $title)
                    DatePicker("Ngày hết hạn", selection: $dueDate, displayedComponents: .date)
                    Picker("Mức độ ưu tiên", selection: $priority) {
                        ForEach(Priority.allCases) { priority in
                            Text(priority.rawValue).tag(priority)
                        }
                    }
                }
                
                // Section dành riêng cho việc nhập ghi chú
                Section(header: Text("Ghi chú")) {
                    // TextEditor cho phép nhập văn bản nhiều dòng.
                    // Chúng ta có thể đặt chiều cao tối thiểu để nó không quá nhỏ.
                    TextEditor(text: $notes)
                        .frame(minHeight: 100)
                }
                
                Section {
                    Button(taskToEdit == nil ? "Lưu công việc" : "Cập nhật công việc") {
                        saveTaskAndDismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .navigationTitle(taskToEdit == nil ? "Thêm công việc mới" : "Chỉnh sửa công việc")
            .navigationBarItems(leading: Button("Hủy") {
                presentationMode.wrappedValue.dismiss()
            })
        }
    }
    
    private func saveTaskAndDismiss() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespaces)
        guard !trimmedTitle.isEmpty else { return }
            
        // Logic để quyết định gọi hàm thêm mới hay cập nhật
        if let task = taskToEdit {
            // Chế độ Chỉnh sửa: Tạo một công việc đã cập nhật và gọi updateTask
            var updatedTask = task
            updatedTask.title = trimmedTitle
            updatedTask.dueDate = dueDate
            updatedTask.priority = priority
            updatedTask.notes = notes.isEmpty ? nil : notes
                
            viewModel.updateTask(task: updatedTask)
        } else {
            // Chế độ Thêm mới: Gọi addTask như cũ
            viewModel.addTask(title: trimmedTitle, dueDate: dueDate, priority: priority, notes: notes)
        }
        
        presentationMode.wrappedValue.dismiss()
    }
}


struct AddTaskView_Previews: PreviewProvider {
    static var previews: some View {
        AddTaskView(viewModel: WeeklyViewModel())
    }
}
#Preview {
    AddTaskView(viewModel: WeeklyViewModel())
}
