//
//  NewsViewsModels.swift
//  News App With API
//
//  Created by Sachit Mittal on 25/11/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class NewsViewsModels {
    
    var articles: [Article] = []
    var isLoading = false
    var errorMessage: String?
    var selectedRegion: NewsRegion = .india
    var selectedCategory: NewsCategory?
    
    // ♾️ Pagination
    var isLoadingMore = false
    var canLoadMore = true
    private var currentPage = 1
    private let pageSize = 10
    private let maxPages = 5
    
    var language: NewsLanguage =
        NewsLanguage(rawValue: UserDefaults.standard.string(forKey: "newsLanguage") ?? "en") ?? .english {
        didSet {
            UserDefaults.standard.set(language.rawValue, forKey: "newsLanguage")
        }
    }
    
    var feedID: String {
        "\(selectedRegion.rawValue)-\(selectedCategory?.rawValue ?? "top")-\(language.rawValue)"
    }
    
    func loadNews(showSkeleton: Bool = true) async {
        if showSkeleton { isLoading = true }
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            let result = try await NewsService.shared.fetchHeadlines(
                region: selectedRegion,
                category: selectedCategory?.rawValue,
                page: 1,
                language: language.rawValue
            )
            articles = result
            currentPage = 1
            canLoadMore = result.count == pageSize
        } catch {
            if Task.isCancelled { return }
            errorMessage = String(localized: "Couldn't load news. Try again.")
        }
    }
    
    func loadMore() async {
        guard canLoadMore, !isLoadingMore, !isLoading else { return }
        
        isLoadingMore = true
        defer { isLoadingMore = false }
        
        let nextPage = currentPage + 1
        
        do {
            let result = try await NewsService.shared.fetchHeadlines(
                region: selectedRegion,
                category: selectedCategory?.rawValue,
                page: nextPage,
                language: language.rawValue
            )
            
            let newOnes = result.filter { new in
                !articles.contains { $0.url == new.url }
            }
            
            articles.append(contentsOf: newOnes)
            currentPage = nextPage
            canLoadMore = result.count == pageSize && nextPage < maxPages
        } catch {
            if Task.isCancelled { return }
            canLoadMore = false
        }
    }
}

