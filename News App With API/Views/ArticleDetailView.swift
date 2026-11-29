//
//  ArticleDetailView.swift
//  News App With API
//
//  Created by Sachit Mittal on 27/11/26.
//

import SwiftUI
import SwiftData

struct ArticleDetailView: View {
    let article: Article
    @State private var showSafari = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                
                Color.clear
                    .frame(height: 300)
                    .overlay {
                        AsyncImage(url: URL(string: article.image ?? "")) { phase in
                            if let image = phase.image {
                                image.resizable().scaledToFill()
                            } else {
                                Rectangle().fill(.gray.opacity(0.3))
                            }
                        }
                    }
                    .clipped()
                
                VStack(alignment: .leading, spacing: 16) {
                    HStack{
                        Text(article.source.name)
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(.red, in: Capsule())
                        Spacer()
                        Text(article.timeAgo)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    
                    Text(article.title)
                        .font(.title2.bold())
                    
                    if let description = article.description {
                        Text(description)
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                    
                    if let content = article.cleanContent {
                        Text(content)
                            .font(.body)
                    }
                    
                    Button { showSafari = true } label: {
                        Label("Read Full Article", systemImage: "safari")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .tint(.red)
                }
                .padding()
            }
        }
        .ignoresSafeArea(edges: .top)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                BookmarkButton(article: article)
            }

            ToolbarSpacer(.fixed, placement: .topBarTrailing)

            ToolbarItem(placement: .topBarTrailing) {
                if let url = URL(string: article.url) {
                    ShareLink(item: url, subject: Text(article.title)) {
                        Image(systemName: "square.and.arrow.up")
                    }
                }
            }
        }
        .sheet(isPresented: $showSafari) {
            if let url = URL(string: article.url) {
                SafariView(url: url)
                    .ignoresSafeArea()
            }
        }
    }
}

#Preview {
    NavigationStack {
        ArticleDetailView(article: .sample)
    }
    .modelContainer(for: BookmarkedArticle.self, inMemory: true)
}
