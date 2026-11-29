//
//  Shimmer.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import SwiftUI

struct Shimmer: ViewModifier {
    @State private var move = false
    @Environment(\.colorScheme) private var colorScheme
    
    func body(content: Content) -> some View {
        content
            .overlay {
                GeometryReader { geo in
                    LinearGradient(
                        colors: [.clear, .white.opacity(0.5), .clear],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .frame(width: geo.size.width * 0.6)
                    .offset(x: move ? geo.size.width : -geo.size.width * 0.6)
                }
                .mask(content)
                .allowsHitTesting(false)
            }
            .onAppear{
                withAnimation(.linear(duration: 1.2).repeatForever(autoreverses: false)) {
                    move = true
                }
            }
    }
}

extension View {
    func shimmer() -> some View {
        modifier(Shimmer())
    }
}
