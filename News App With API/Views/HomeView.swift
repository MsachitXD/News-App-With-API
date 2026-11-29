//
//  HomeView.swift
//  News App With API
//
//  Created by Sachit Mittal on 25/11/26.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    
    @State private var viewModel = NewsViewsModels()
    @Namespace private var zoom
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack(alignment: .firstTextBaseline) {
                    Text("News")
                        .font(.largeTitle.bold())
                    Spacer()
                    Text(Date.now, format: .dateTime.day().month(.abbreviated))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    NavigationLink {
                        SearchView()
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .font(.title3.bold())
                            .foregroundStyle(.primary)
                            .padding(.leading, 8)
                    }
                    NavigationLink {
                        BookmarksView()
                    } label: {
                        Image(systemName: "heart")
                            .font(.title3.bold())
                            .foregroundStyle(.primary)
                            .padding(.leading, 8)
                    }
                    
                    Menu {
                        Picker("Language", selection: $viewModel.language) {
                            ForEach(NewsLanguage.allCases) { lang in
                                Text(lang.title).tag(lang)
                            }
                        }
                    } label: {
                        HStack(spacing: 4) {
                                Image(systemName: "character.bubble")
                                Text(viewModel.language == .hindi ? "हि" : "EN")
                                    .font(.caption.bold())
                            }
                            .font(.title3.bold())
                            .foregroundStyle(.primary)
                            .padding(.leading, 8)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
                .tint(.primary)
                
                RegionPicker(selected: $viewModel.selectedRegion)
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                
                CategoryBar(selected: $viewModel.selectedCategory)
                
                Group {
                    if viewModel.isLoading {
                        LoadingView()
                    } else if let error = viewModel.errorMessage {
                        ErrorView(message: error) {
                            Task { await viewModel.loadNews() }
                        }
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                
                                if let first = viewModel.articles.first {
                                    NavigationLink(value: first) {
                                        HeroCard(article: first)
                                    }
                                    .buttonStyle(.plain)
                                    .matchedTransitionSource(id: first.id, in: zoom)
                                    .staggeredAppear(index: 0)
                                }
                                
                                ForEach(Array(viewModel.articles.dropFirst().enumerated()), id: \.element.id) { index, article in
                                    NavigationLink(value: article) {
                                        ArticleRow(article: article)
                                    }
                                    .buttonStyle(.plain)
                                    .matchedTransitionSource(id: article.id, in: zoom)
                                    .staggeredAppear(index: index + 1)
                                    .scrollTransition { content, phase in
                                        content
                                            .opacity(phase.isIdentity ? 1 : 0.4)
                                            .scaleEffect(phase.isIdentity ? 1 : 0.92)
                                    }
                                }
                                
                                if viewModel.canLoadMore {
                                    ProgressView()
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .task {
                                            await viewModel.loadMore()
                                        }
                                } else if !viewModel.articles.isEmpty {
                                    Text("You're all caught up ✅")
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                        .padding()
                                }
                            }
                            .padding()
                        }
                        .refreshable {
                            await viewModel.loadNews(showSkeleton: false)
                        }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("News")
            .toolbar(.hidden, for: .navigationBar)
            .task(id: viewModel.feedID) {
                await viewModel.loadNews()
            }
            .navigationDestination(for: Article.self) { article in
                ArticleDetailView(article: article)
                    .navigationTransition(.zoom(sourceID: article.id, in: zoom))
            }
        }
    }
}

#Preview("English") {
    HomeView()
        .modelContainer(for: BookmarkedArticle.self, inMemory: true)
}

#Preview("हिन्दी") {
    HomeView()
        .modelContainer(for: BookmarkedArticle.self, inMemory: true)
        .environment(\.locale, Locale(identifier: "hi"))   // 👈 forces Hindi
}
