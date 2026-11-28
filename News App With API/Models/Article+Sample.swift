//
//  Article+Sample.swift
//  News App With API
//
//  Created by Sachit Mittal on 25/11/26.
//

import Foundation

extension Article {
    static let sample = Article(
        title: "India beats Australia in thrilling final match at Ahmedabad",
        description: "A last-over finish sealed the win.",
        content: "Full article text here...",
        url: "https://example.com/news/1",
        image: "https://picsum.photos/400",
        publishedAt: "2026-11-25T10:00:00Z",
        source: Source(name: "NDTV", url: "https://ndtv.com")
    )

    static let sampleNoImage = Article(
        title: "Breaking: New tech policy announced today",
        description: nil,
        content: nil,
        url: "https://example.com/news/2",
        image: nil,
        publishedAt: "2026-11-25T08:00:00Z",
        source: Source(name: "The Hindu", url: nil)
    )
    
    static let placeholder = Article(
        title: "Loading headline text goes here for the news",
        description: nil,
        content: nil,
        url: "placeholder",
        image: nil,
        publishedAt: "",
        source: Source(name: "Source name", url: nil)
    )
}
