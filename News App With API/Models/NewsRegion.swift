//
//  NewsRegions.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import SwiftUI

enum NewsRegion: String, CaseIterable, Identifiable {
    case india = "India"
    case world = "World"
    
    var id: Self { self }
    
    var title: LocalizedStringKey {
           switch self {
           case .india: "India"
           case .world: "World"
           }
       }
    
    var icon: String {
        switch self {
        case .india: "flag.fill"
        case .world: "globe"
        }
    }
}
