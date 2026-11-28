//
//  NewsRegions.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import Foundation

enum NewsRegion: String, CaseIterable, Identifiable {
    case india = "India"
    case world = "World"
    
    var id: Self { self }
    
    var icon: String {
        switch self {
        case .india: "flag.fill"
        case .world: "globe"
        }
    }
}
