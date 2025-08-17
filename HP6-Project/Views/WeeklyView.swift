//
//  WeeklyView.swift
//  HP6-Project
//
//  Created by ho on 6/8/25.
//

import SwiftUI

struct WeeklyView: View {
    // Sử dụng @State để lưu trữ danh sách công việc (tạm thời)
    @StateObject private var viewModel = WeeklyViewModel()
    
    // State để điều khiển việc hiển thị sheet Thêm mới
    @State private var showingAddTaskView = false
    
    // State để lưu trữ công việc đang được chọn để sửa
    @State private var selectedTaskForEdit: Task?
    
    
    var body: some View {
        NavigationView {
            VStack {
                // Header (sẽ được làm động ở giai đoạn sau)
                Text("Tuần này")
                    .font(.title)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                
                // Danh sách các công việc
                List {
                    // Dùng ForEach với $tasks để có thể binding từng task
                    ForEach($viewModel.tasks) { $task in
                        HomeView(task: $task, onEdit: {
                            // Đây là hành động sẽ được thực thi khi nút sửa
                            // bên trong TaskRowView được nhấn.
                            self.selectedTaskForEdit = task
                        })
                            //.contentShape(Rectangle()) // Mở rộng vùng có thể nhấn
                            //.onTapGesture {
                                // Khi nhấn vào một hàng, gán công việc đó cho state
                                //self.selectedTaskForEdit = task
                            //}
                    }
                    .onDelete(perform: viewModel.deleteTask)
                }
                .listStyle(InsetGroupedListStyle())
            }
            .navigationTitle("Tuần Của Tôi")
            .navigationBarItems(
                leading: EditButton(),
                trailing: Button(action: {
                    // Khi nhấn nút, đặt state thành true để mở sheet
                    showingAddTaskView = true
                }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
            )
            // Sheet để Thêm mới công việc
            .sheet(isPresented: $showingAddTaskView) {
                // Truyền ViewModel vào AddTaskView
                AddTaskView(viewModel: viewModel)
            }
            
            // Sheet để Chỉnh sửa công việc
            // Nó sẽ được kích hoạt khi `selectedTaskForEdit` không còn là nil
            .sheet(item: $selectedTaskForEdit) { task in
                AddTaskView(viewModel: viewModel, taskToEdit: task)
                
                // 1. Gọi hàm kiểm tra khi View xuất hiện
                    .onAppear {
                        // Chạy hàm này một cách bất đồng bộ trên luồng chính
                        // để tránh các vấn đề tiềm ẩn về cập nhật UI.
                        DispatchQueue.main.async {
                            viewModel.checkForTodayTasks()
                        }
                    }
                
                // 2. Hiển thị Alert khi cờ `shouldShowTodayTasksAlert` được bật
                    .alert(isPresented: $viewModel.shouldShowTodayTasksAlert) {
                        Alert(
                            title: Text("Công việc hôm nay"),
                            message: Text(viewModel.todayTasksAlertMessage),
                            dismissButton: .default(Text("OK"))
                        )
                    }
            }
        }
    }
}

    struct WeeklyView_Previews: PreviewProvider {
        static var previews: some View {
            WeeklyView()
        }
    }


#Preview {
    WeeklyView()
}

