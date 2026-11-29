//
//  SearchViewModel.swift
//  News App With API
//
//  Created by Sachit Mittal on 28/11/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class SearchViewModel {
    var query = ""
    var results: [Article] = []
    var isSearching = false
    
    func search() async {
        let text = query.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard text.count >= 3 else {
            results = []
            isSearching = false
            return
        }
        
        isSearching = true
        
        try? await Task.sleep(for: .milliseconds(500))
        if Task.isCancelled { return }
        
        do {
            let lang = UserDefaults.standard.string(forKey: "newsLanguage") ?? "en"
            results = try await NewsService.shared.search(query: text, language: lang)
        } catch {
            if Task.isCancelled { return }
            results = []
        }
        isSearching = false
    }
}
