//
//  APIError.swift
//  SwiftUI-Concurrency
//
//  Created by Upendra Nimmala on 8/11/26.
//
import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case networkError(Error)
    case decodingError(Error)
    case invalidStatusCode(Int)
    case invalidResponse
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .networkError(let error):
            return error.localizedDescription
        case .decodingError(let error):
            return error.localizedDescription
        case .invalidStatusCode(let code):
            return "invalid status code: \(code)"
        case .invalidResponse:
            return "Invalid response"
        }
    }
}
