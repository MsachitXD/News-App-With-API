//
//  Constants.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import Foundation

enum Constants {
    static let apiKey: String = {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "GNEWS_API_KEY") as? String,
              !key.isEmpty else {
            fatalError("❌ GNEWS_API_KEY missing. Add it to Secrets.xcconfig")
        }
        return key
    }()

    static let baseURL = "https://gnews.io/api/v4"
}
