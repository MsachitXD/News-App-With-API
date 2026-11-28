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
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: BookmarkedArticle.self)
    }
}
