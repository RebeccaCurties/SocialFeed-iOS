//
//  APIService.swift
//  SocialFeedApp
//
//  Created by Rebecca on 22/11/26.
//

import Foundation

struct APIService {
    
    private let networkClient: NetworkClient
    private let baseURL = "https://jsonplaceholder.typicode.com"
    
    init(networkClient: NetworkClient = NetworkClient()) {
        self.networkClient = networkClient
    }
    
    func fetchPosts() async throws -> [Post]{
        let url = try makeURL(path: "posts")
        return try await networkClient.get(url, as: [Post].self)
    }
    
    func fetchUsers() async throws -> [User] {
        let url = try makeURL(path: "users")
        return try await networkClient.get(url, as: [User].self)
    }
    
    func fetchComments(_ postID: Int) async throws -> [Comment] {
        let url = try makeURL(path: "posts/\(postID)/comments")
        return try await networkClient.get(url, as: [Comment].self)
    }
    
    private func makeURL(path: String) throws -> URL {
        guard let url = URL(string: "\(baseURL)/\(path)") else{
            throw NetworkError.invalidResponse
        }
        return url
    }
}
