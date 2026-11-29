//
//  CategoryChips.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import SwiftUI

struct CategoryChips: View {
    let title: LocalizedStringKey
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    
    var body: some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .foregroundStyle(isSelected ? Color.white : Color.primary)
                .background(
                    isSelected ? Color.red : Color(.secondarySystemGroupedBackground), in: Capsule()
                )
                .overlay {
                    Capsule().stroke(.gray.opacity(isSelected ? 0 : 0.2))
                }
                .buttonStyle(.plain)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isSelected)
        }
    }
}

#Preview {
    CategoryChips(title: "Sports", icon: "sportscourt.fill", isSelected: true) {}
    CategoryChips(title: "Tech", icon: "cpu", isSelected: false) {}
}
