//
//  SearchView.swift
//  News App With API
//
//  Created by Sachit Mittal on 28/11/26.
//

import SwiftUI

struct SearchView: View {
    @State private var viewModel = SearchViewModel()
    
    var body: some View {
        Group{
            if viewModel.query.count < 3 {
                ContentUnavailableView(
                    "Search News",
                    systemImage: "magnifyinggless",
                    description: Text("Type at least 3 letters")
                )
            } else if viewModel.isSearching {
                ProgressView()
            } else if viewModel.results.isEmpty {
                ContentUnavailableView.search(text: viewModel.query)
            } else {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(viewModel.results) { article in
                            NavigationLink {
                                ArticleDetailView(article: article)
                            } label: {
                                ArticleRow(article: article)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $viewModel.query, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search news...")
        .task(id: viewModel.query) {
            await viewModel.search()
        }
    }
}

#Preview {
    NavigationStack {
        SearchView()
    }
}
