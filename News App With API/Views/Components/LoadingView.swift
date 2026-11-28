//
//  LoadingView.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ScrollView{
            VStack(spacing: 16) {
                HeroCard(article: .placeholder)
                ForEach(0..<5, id: \.self) { _ in
                    ArticleRow(article: .placeholder)
                }
            }
            .padding()
            .redacted(reason: .placeholder)
            .shimmer()
        }
        .scrollDisabled(true)
    }
}

#Preview {
    LoadingView()
        .background(Color(.systemGroupedBackground))
}
