//
//  HeroCard.swift
//  News App With API
//
//  Created by Sachit Mittal on 25/11/26.
//

import SwiftUI

struct HeroCard: View {
    
    let article: Article
    
    var body: some View {
        ZStack(alignment: .bottomLeading){
            
            Color.clear
                .frame(height: 240)
                .overlay {
                    AsyncImage(url: URL(string: article.image ?? "")) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFill()
                        } else {
                            Rectangle().fill(.gray.opacity(0.3))
                        }
                    }
                }
                .clipped()
            
            LinearGradient(
                colors: [.clear, .black.opacity(0.85)],
                startPoint: .center,
                endPoint: .bottom
            )
            
            VStack(alignment: .leading, spacing: 8) {
                Text("TOP STORY")
                    .font(.caption2.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.red, in: Capsule())
                
                Text(article.title)
                    .font(.title3.bold())
                    .foregroundStyle(.white)
                    .lineLimit(3)
                
                Text(article.source.name)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.8))
            }
            .padding()
        }
        .frame(height: 240)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.15), radius: 10,y: 5)
    }
}

#Preview {
    HeroCard(article: .sample)
        .padding()
}
