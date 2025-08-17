//
//  HomeView.swift
//  HP6-Project
//
//  Created by ho on 27/7/25.
//

import SwiftUI

struct HomeView: View {
    // Binding để view có thể cập nhật trạng thái của Task từ view cha
    @Binding var task: Task
    
    // THUỘC TÍNH MỚI: Closure được gọi khi người dùng nhấn nút sửa.
    // View cha (WeeklyView) sẽ quyết định hành động cụ thể là gì.
    let onEdit: () -> Void
    
        var body: some View {
            HStack(spacing: 15) {
                // Checkbox để đánh dấu hoàn thành
                Button(action: {
                    withAnimation(.spring()) {
                        task.isCompleted.toggle()
                    }
                }) {
                    Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                        .font(.title2)
                        .foregroundColor(task.isCompleted ? .green : .gray)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    // Tiêu đề công việc, có gạch ngang nếu đã hoàn thành
                    Text(task.title)
                        .font(.headline)
                        .strikethrough(task.isCompleted, color: .primary)
                        .opacity(task.isCompleted ? 0.6 : 1.0)
                    
                    // Hiển thị ngày và mức độ ưu tiên
                    HStack {
                        Text(task.dueDate, style: .date)
                        Text("|")
                        Text(task.priority.rawValue)
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .opacity(task.isCompleted ? 0.6 : 1.0)
                    
                    // Hiển thị ghi chú nếu có
                        if let notes = task.notes, !notes.trimmingCharacters(in: .whitespaces).isEmpty {
                            Text(notes)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                }
                
                Spacer()
                
                // NÚT BẤM CHỈNH SỬA MỚI
                Button(action: {
                    // Khi nút được nhấn, gọi closure onEdit.
                    onEdit()
                }) {
                    Image(systemName: "ellipsis.circle.fill")
                        .font(.title2)
                        .foregroundColor(.gray)
                }
                // Dùng BorderlessButtonStyle để nút không chiếm toàn bộ hàng trong List
                .buttonStyle(BorderlessButtonStyle())
            }
            .padding(.vertical, 8)
        }
    }

    // Preview để test giao diện của TaskRowView
struct TaskRowView_Previews: PreviewProvider {
    static var previews: some View {
            // Sử dụng .constant để tạo một binding tĩnh cho preview
        HomeView(task: .constant(Task.sampleTasks[0]), onEdit: {})
            .padding()
            .previewLayout(.sizeThatFits)
            
        HomeView(task: .constant(Task.sampleTasks[2]), onEdit: {})
            .padding()
            .previewLayout(.sizeThatFits)
    }
}
#Preview {
    HomeView(task: .constant(Task.sampleTasks[0]), onEdit: {})
}
