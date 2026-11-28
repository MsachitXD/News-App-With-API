//
//  ArticleRow.swift
//  News App With API
//
//  Created by Sachit Mittal on 25/11/26.
//

import SwiftUI

struct ArticleRow: View {
    
    let article: Article
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            
            AsyncImage(url: URL(string: article.image ?? "")) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                default:
                    Rectangle()
                        .fill(.gray.opacity(0.2))
                        .overlay{
                            Image(systemName: "newspaper")
                                .foregroundStyle(.gray)
                        }
                }
            }
            .frame(width: 90, height: 90)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            
            VStack(alignment: .leading, spacing: 6){
                Text(article.title)
                    .font(.headline)
                    .lineLimit(3)
                
                Text(article.source.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 12)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.06), radius: 6,y:3)
    }
}

#Preview {
    VStack(spacing: 16) {
            ArticleRow(article: .sample)
            ArticleRow(article: .sampleNoImage)
        }
    .padding()
    .background(Color(.systemGroupedBackground))
}
