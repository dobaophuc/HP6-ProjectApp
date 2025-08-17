//
//  ContentView.swift
//  HP6-Project
//
//  Created by ho on 29/6/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            TabView {
                WeeklyView()
                    .tabItem {
                        Image(systemName: "house.fill")
                            .foregroundColor(.blue)
                    }
                SettingsView()
                    .tabItem {
                        Image(systemName: "gearshape.fill")
                            .foregroundColor(.blue)
                    }
                ProfileView()
                    .tabItem {
                        Image(systemName: "person.crop.circle.fill")
                            .foregroundColor(.blue)
                    }
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
