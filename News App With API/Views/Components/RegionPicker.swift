//
//  RegionPicker.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import SwiftUI

struct RegionPicker: View {
    @Binding var selected: NewsRegion
    @Namespace private var underline
    
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(NewsRegion.allCases) { region in
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                        selected = region
                    }
                } label: {
                    VStack(spacing: 0) {
                        Label(region.rawValue, systemImage: region.icon)
                            .font(.headline)
                            .foregroundStyle(selected == region ? .primary : .secondary)
                        
                        ZStack{
                            Capsule()
                                .fill(.clear)
                                .frame(height: 3)
                            
                            if selected == region{
                                Capsule()
                                    .fill(.red)
                                    .frame(height: 3)
                                    .matchedTransitionSource(id: "underline", in: underline)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
    }
}

#Preview {
    @Previewable @State var region: NewsRegion = .india
    RegionPicker(selected: $region)
        .padding()
}
