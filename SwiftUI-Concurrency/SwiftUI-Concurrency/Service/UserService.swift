//
//  UserService.swift
//  SwiftUI-Concurrency
//
//  Created by Upendra Nimmala on 8/11/26.
//
/*
 fetchUsers() means this function’s job is to get users.

 async means the function does some work that may take time, like waiting for an API response.

 throws means the function can fail and return an error, for example if the internet is down or the server fails.

 -> [User] means when the function succeeds, it returns an array of users.

 So in simple English:

 “fetchUsers() calls the API. It may take some time, it may fail, and if it succeeds it gives me a list of users.”
 */
import Foundation
struct UserService {
    func getUserService() async throws -> [User] {
        guard  let url = URL(string: "https://jsonplaceholder.typicode.com/users") else {
            throw APIError.invalidURL
        }
        let (data, response): (Data, URLResponse)
        do {
            (data, response) = try await URLSession.shared.data(from: url)
        } catch {
            throw APIError.networkError(error)
        }

        guard let httpResponse =  response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        guard httpResponse.statusCode == 200 else {
            throw APIError.invalidStatusCode(httpResponse.statusCode)
        }
        do {
            let users = try JSONDecoder().decode([User].self, from: data)
            return users
        } catch {
            throw APIError.decodingError(error)
        }
        
    }
}
