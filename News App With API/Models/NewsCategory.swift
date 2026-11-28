//
//  NewsCategory.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import Foundation

enum NewsCategory: String, CaseIterable, Identifiable {
    case business, technology, entertainment, sports, science, health

    var id: Self { self }

    var title: String { rawValue.capitalized }

    var icon: String {
        switch self {
        case .business:      "briefcase.fill"
        case .technology:    "cpu"
        case .entertainment: "film"
        case .sports:        "sportscourt.fill"
        case .science:       "atom"
        case .health:        "heart.fill"
        }
    }
}
