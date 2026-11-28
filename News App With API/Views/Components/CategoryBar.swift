//
//  CategoryBar.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import SwiftUI

struct CategoryBar: View {
    @Binding var selected: NewsCategory?
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                
                CategoryChips(title: "Top", icon: "star.fill", isSelected: selected == nil) {
                    selected = nil
                }
                
                ForEach(NewsCategory.allCases) { category in
                    CategoryChips(title: category.title, icon: category.icon, isSelected: selected == category) {
                        selected = category
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 6)
        }
    }
}

#Preview {
    @Previewable @State var category: NewsCategory? = nil
    CategoryBar(selected: $category)
}
