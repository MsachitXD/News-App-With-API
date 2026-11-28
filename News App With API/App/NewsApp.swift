//
//  NewsApp.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import SwiftUI

struct NewsApp: View {
    
    @State private var viewModel = NewsViewsModels()
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        
        VStack{
            if viewModel.isLoading{
                ProgressView("Loading...")
            } else if let error = viewModel.errorMessage {
                Text(error).foregroundStyle(.red)
            } else {
                Text("\(viewModel.articles.count) articles")
                Text(viewModel.articles.first?.title ?? "")
                    .padding()
            }
        }
        .task {
            await viewModel.loadNews()
        }
    }
}

#Preview {
    NewsApp()
}
