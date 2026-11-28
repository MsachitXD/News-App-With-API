//
//  NewsError.swift
//  News App With API
//
//  Created by Sachit Mittal on 24/11/26.
//

import Foundation

enum NewsError: Error {
    case badURL
    case badResponse
    case decodingFailed
}
