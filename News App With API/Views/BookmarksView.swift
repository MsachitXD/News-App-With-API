//
//  BookmarksView.swift
//  News App With API
//
//  Created by Sachit Mittal on 28/11/26.
//

import SwiftUI
import SwiftData

struct BookmarksView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \BookmarkedArticle.savedAt, order: .reverse)
    private var bookmarks: [BookmarkedArticle]
    
    var body: some View {
        Group {
            if bookmarks.isEmpty {
                ContentUnavailableView(
                    "No Saved News",
                    systemImage: "heart",
                    description: Text("Tap ♥ on any article to save it")
                )
            } else {
                List {
                    ForEach(bookmarks) { bookmark in
                        NavigationLink {
                            ArticleDetailView(article: bookmark.asArticle)
                        } label: {
                            ArticleRow(article: bookmark.asArticle)
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                    }
                    .onDelete { offsets in
                        for index in offsets {
                            context.delete(bookmarks[index])
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Saved")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        BookmarksView()
    }
    .modelContainer(for: BookmarkedArticle.self, inMemory: true)
}
