//
//  SplashView.swift
//  News App With API
//
//  Created by Sachit Mittal on 29/11/26.
//

import SwiftUI

struct SplashView: View {
    @Environment(\.colorScheme) private var colorScheme
    private var isDark: Bool { colorScheme == .dark }
    @State private var showLogo = false
    @State private var showRing = false
    @State private var showTitle = false
    @State private var showTagline = false

    var body: some View {
        ZStack {
            Color("LaunchBackground")
                .ignoresSafeArea()

            VStack(spacing: 24) {

                // 🔴 Logo + ripple ring
                ZStack {
                    Circle()
                        .stroke(.white.opacity(0.5), lineWidth: 2)
                        .frame(width: 120, height: 120)
                        .scaleEffect(showRing ? 2.2 : 0.8)
                        .opacity(showRing ? 0 : (showLogo ? 1 : 0))

                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .fill(isDark ? Color("BrandRed") : .white)
                        .frame(width: 110, height: 110)
                        .overlay {
                            Image(systemName: "newspaper.fill")
                                .font(.system(size: 50, weight: .bold))
                                .foregroundStyle(isDark ? .white : Color("BrandRed"))
                        }
                        .shadow(color: .black.opacity(0.2), radius: 20, y: 10)
                        .scaleEffect(showLogo ? 1 : 0.4)
                        .opacity(showLogo ? 1 : 0)
                }

                // 📝 Title + tagline
                VStack(spacing: 6) {
                    Text("TOP STORY")
                        .font(.system(size: 40, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)
                        .opacity(showTitle ? 1 : 0)
                        .offset(y: showTitle ? 0 : 16)
                        .blur(radius: showTitle ? 0 : 8)

                    Text("India  •  World")
                        .font(.subheadline.weight(.medium))
                        .tracking(2)
                        .foregroundStyle(.white.opacity(0.8))
                        .opacity(showTagline ? 1 : 0)
                        .offset(y: showTagline ? 0 : 10)
                }
            }
        }
        .task {
            withAnimation(.spring(duration: 0.7, bounce: 0.35)) { showLogo = true }

            try? await Task.sleep(for: .milliseconds(250))
            withAnimation(.easeOut(duration: 1.0)) { showRing = true }

            try? await Task.sleep(for: .milliseconds(150))
            withAnimation(.smooth(duration: 0.6)) { showTitle = true }

            try? await Task.sleep(for: .milliseconds(200))
            withAnimation(.smooth(duration: 0.6)) { showTagline = true }
        }
    }
}

#Preview {
    SplashView()
}
