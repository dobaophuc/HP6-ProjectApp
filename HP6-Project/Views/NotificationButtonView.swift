//
//  NotificationButtonView.swift
//  HP6-Project
//
//  Created by ho on 23/8/25.
//

import SwiftUI

struct NotificationButtonView: View {
    // Nhận số lượng để hiển thị trên badge
    let count: Int
    // Nhận hành động để thực thi khi nút được nhấn
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .topTrailing) {
                // Icon chuông chính
                Image(systemName: "bell.fill")
                    .font(.title2)
                    .foregroundColor(.primary)

                // Badge chỉ hiển thị khi count > 0
                if count > 0 {
                    Text(String(count))
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(5)
                        .background(Color.red)
                        .clipShape(Circle())
                        // Dịch chuyển badge ra góc trên bên phải
                        .offset(x: 10, y: -10)
                }
            }
        }
    }
}

#Preview {
    NotificationButtonView(count: 6, action: {})
}
