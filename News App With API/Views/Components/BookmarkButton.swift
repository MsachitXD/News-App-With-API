//
//  BookmarkButton.swift
//  News App With API
//
//  Created by Sachit Mittal on 28/11/26.
//

import SwiftUI
import SwiftData

struct BookmarkButton: View {
    let article: Article
    
    @Environment(\.modelContext) private var context
    @Query private var bookmarks: [BookmarkedArticle]
    
    private var isSaved: Bool {
        bookmarks.contains { $0.url == article.url }
    }
    
    var body: some View {
        Button {
            toggle()
        } label: {
            Image(systemName: isSaved ? "heart.fill" : "heart")
                .font(.title3)
                .foregroundStyle(isSaved ? Color.red : Color.primary)
                .contentTransition(.symbolEffect(.replace))
                .symbolEffect(.bounce, value: isSaved)
        }
        .sensoryFeedback(.impact, trigger: isSaved)
    }
    
    private func toggle() {
        if let existing = bookmarks.first(where: { $0.url == article.url }) {
            context.delete(existing)
        } else {
            context.insert(BookmarkedArticle(article: article))
        }
    }
}

#Preview {
    BookmarkButton(article: .sample)
        .modelContainer(for: BookmarkedArticle.self, inMemory: true)
}
