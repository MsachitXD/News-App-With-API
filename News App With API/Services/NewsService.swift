//
//  NewsService.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import Foundation

final class NewsService {
    
    static let shared = NewsService()
    private init() {}
    
    func fetchHeadlines(region: NewsRegion, category: String? = nil, page: Int = 1, language: String = "en") async throws-> [Article] {
        
        var components = URLComponents(string: "\(Constants.baseURL)/top-headlines")
        
        var params = [
            URLQueryItem(name: "lang", value: language),
            URLQueryItem(name: "max", value: "10"),
            URLQueryItem(name: "page", value: "\(page)"),
            URLQueryItem(name: "apikey", value: Constants.apiKey)
        ]
        
        switch region {
        case .india:
            params.append(URLQueryItem(name: "country", value: "in"))
            params.append(URLQueryItem(name: "category", value: category ?? "general"))
        case .world:
            params.append(URLQueryItem(name: "category", value: category ?? "world"))
        }
        
        components?.queryItems = params
        
        guard let url = components?.url else { throw NewsError.badURL }
        return try await fetchArticles(from: url)
    }
    
    func search(query: String, language: String = "en") async throws -> [Article] {
            var components = URLComponents(string: "\(Constants.baseURL)/search")
            components?.queryItems = [
                URLQueryItem(name: "q", value: query),
                URLQueryItem(name: "lang", value: language),
                URLQueryItem(name: "max", value: "10"),
                URLQueryItem(name: "apikey", value: Constants.apiKey)
            ]

            guard let url = components?.url else { throw NewsError.badURL }
            return try await fetchArticles(from: url)
        }
    
    private func fetchArticles(from url: URL) async throws -> [Article] {
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 else {
            throw NewsError.badResponse
        }
        
        do {
            return try JSONDecoder().decode(NewsResponse.self, from: data).articles
        } catch {
            throw NewsError.decodingFailed
        }
    }
}
