//
//  BookmarkedArticle.swift
//  News App With API
//
//  Created by Sachit Mittal on 28/11/26.
//

import Foundation
import SwiftData

@Model
final class BookmarkedArticle {
    @Attribute(.unique) var url: String
    var title: String
    var articleDescription: String?
    var content: String?
    var image: String?
    var publishedAt: String
    var sourceName: String
    var savedAt: Date

    init(article: Article) {
        url = article.url
        title = article.title
        articleDescription = article.description
        content = article.content
        image = article.image
        publishedAt = article.publishedAt
        sourceName = article.source.name
        savedAt = .now
    }

    // Convert back so we can reuse ArticleRow + Detail
    var asArticle: Article {
        Article(
            title: title,
            description: articleDescription,
            content: content,
            url: url,
            image: image,
            publishedAt: publishedAt,
            source: Source(name: sourceName, url: nil)
        )
    }
}
