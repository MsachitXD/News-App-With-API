//
//  StaggeredAppear.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import SwiftUI

struct StaggeredAppear: ViewModifier {
    let index: Int
    @State private var isVisible = false
    
    func body(content: Content) -> some View {
        content
            .opacity(isVisible ? 1 : 0)
            .offset(y: isVisible ? 0 : 20)
            .onAppear{
                let delay = Double(min(index, 8)) * 0.06
                withAnimation(.spring(response: 0.5, dampingFraction: 0.8).delay(delay)) {
                    isVisible = true
                }
            }
    }
}

extension View {
    func staggeredAppear(index: Int) -> some View {
        modifier(StaggeredAppear(index: index))
    }
}
