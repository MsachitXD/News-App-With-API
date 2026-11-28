//
//  NewsResponse.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import Foundation

struct NewsResponse: Codable {
    let totalArticles: Int
    let articles: [Article]
}
