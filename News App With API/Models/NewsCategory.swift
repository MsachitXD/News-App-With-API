//
//  NewsCategory.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import SwiftUI

enum NewsCategory: String, CaseIterable, Identifiable {
    case business, technology, entertainment, sports, science, health

    var id: Self { self }

    var title: LocalizedStringKey {
            switch self {
            case .business:      "Business"
            case .technology:    "Technology"
            case .entertainment: "Entertainment"
            case .sports:        "Sports"
            case .science:       "Science"
            case .health:        "Health"
            }
        }
    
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
