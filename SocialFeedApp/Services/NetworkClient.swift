//
//  NetworkClient.swift
//  SocialFeed-iOS
//
//  Created by Rebecca on 17/12/26.
//

import Foundation

enum NetworkError: Error {
    case invalidResponse
    case unacceptableStatusCode(Int)
}

struct NetworkClient {
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func get<T: Decodable>(_ url: URL, as type: T.Type) async throws -> T {
        let request = URLRequest(url: url)
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.unacceptableStatusCode(httpResponse.statusCode)
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}
