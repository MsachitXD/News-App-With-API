//
//  Article+Formatting.swift
//  News App With API
//
//  Created by Sachit Mittal on 27/11/26.
//

import Foundation

extension Article {
    var publishedDate: Date? {
        try? Date(publishedAt, strategy: .iso8601)
    }

    var timeAgo: String {
        guard let date = publishedDate else { return "" }
        return date.formatted(.relative(presentation: .named))
    }

    // 👇 NEW: removes "[1553 chars]" from the end
    var cleanContent: String? {
        guard let content else { return nil }
        if let range = content.range(of: " [", options: .backwards) {
            return String(content[..<range.lowerBound]) + "…"
        }
        return content
    }
}
