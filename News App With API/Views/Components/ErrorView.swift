//
//  ErrorView.swift
//  News App With API
//
//  Created by Sachit Mittal on 26/11/26.
//

import SwiftUI

struct ErrorView: View {
    let message: String
    let retry: () -> Void
    
    var body: some View {
        ContentUnavailableView {
            Label("No News", systemImage: "wifi.slash")
        } description: {
            Text(message)
        } actions: {
            Button("Try Again", action: retry)
                .buttonStyle(.borderedProminent)
                .tint(.red)
        }
    }
}

#Preview {
    ErrorView(message: "Could't load news. Try again.") {}
}
