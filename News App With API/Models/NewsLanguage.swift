//
//  NewsLanguage.swift
//  News App With API
//
//  Created by Sachit Mittal on 29/11/26.
//

import Foundation

enum NewsLanguage: String, CaseIterable, Identifiable {
    case english = "en"
    case hindi = "hi"

    var id: Self { self }

    var title: String {
        switch self {
        case .english: "English"
        case .hindi:   "हिन्दी"
        }
    }
}
