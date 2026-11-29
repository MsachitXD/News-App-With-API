//
//  News_App_With_APIApp.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import SwiftUI
import SwiftData

@main
struct News_App_With_APIApp: App {
    @State private var showSplash = true
    
    var body: some Scene {
        WindowGroup {
            ZStack{
                HomeView()
                
                if showSplash {
                    SplashView()
                        .transition(.opacity.combined(with: .scale(scale: 1.5)))
                        .zIndex(1)
                }
            }
            .task {                                 // 👈 new
                try? await Task.sleep(for: .seconds(1.8))
                withAnimation(.easeOut(duration: 0.5)) {
                    showSplash = false
                }
            }
        }
        .modelContainer(for: BookmarkedArticle.self)
    }
}
