//
//  Article.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import Foundation

struct Article: Codable, Identifiable, Hashable {
    var id: String { url }
    let title: String
    let description: String?
    let content: String?
    let url: String
    let image: String?
    let publishedAt: String
    let source: Source
}
