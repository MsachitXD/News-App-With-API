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
    
    var feedID: String {
        "\(selectedRegion.rawValue)-\(selectedCategory?.rawValue ?? "top")"
    }
    
    func loadNews(showSkeleton: Bool = true) async {
        if showSkeleton { isLoading = true }
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            let result = try await NewsService.shared.fetchHeadlines(
                region: selectedRegion,
                category: selectedCategory?.rawValue,
                page: 1
            )
            articles = result
            currentPage = 1
            canLoadMore = result.count == pageSize
        } catch {
            if Task.isCancelled { return }
            errorMessage = "Couldn't load news. Try again"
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
                page: nextPage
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

