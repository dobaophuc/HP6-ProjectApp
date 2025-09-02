//
//  SettingsView.swift
//  HP6-Project
//
//  Created by ho on 27/7/25.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var colorSchemeManager: ColorSchemeManager

    enum AppearanceMode: String, CaseIterable {
        case light = "Sáng"
        case dark = "Tối"
        case system = "Hệ thống"
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Giao diện")) {
                    // Toggle được liên kết trực tiếp với biến isDarkMode trong manager
                    Toggle(isOn: $colorSchemeManager.isDarkMode) {
                        Label("Chế độ tối", systemImage: "moon.fill")
                    }
                }

                Section(header: Text("Xem trước")) {
                    VStack(alignment: .center, spacing: 20) {
                        Image(systemName: colorSchemeManager.isDarkMode ? "moon.stars.fill" : "sun.max.fill")
                            .font(.system(size: 80))
                            .foregroundColor(.primary)

                        Text(colorSchemeManager.isDarkMode ? "Bây giờ là ban đêm..." : "Đây là ban ngày!")
                            .font(.headline)
                    }
                    .frame(maxWidth: .infinity, minHeight: 150)
                    .padding()
                }
            }
            .navigationTitle("Cài đặt")
        }
    }
}


#Preview {
    SettingsView()
}
