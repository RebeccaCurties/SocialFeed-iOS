//
//  APIService.swift
//  SocialFeedApp
//
//  Created by Rebecca on 22/11/26.
//

import Foundation

struct APIService {
    func fetchPosts() async throws -> [Post]{
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else{
            throw URLError(.badServerResponse)
        }
        let posts = try JSONDecoder().decode([Post].self, from: data)
        print("Returned posts: \(posts.count)")
        return posts
    }
    
    func fetchUsers() async throws -> [User] {
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        let users = try JSONDecoder().decode([User].self, from: data)
        print("Users count : \(users.count)")
        return users
    }
    
    func fetchComments(_ postID: Int) async throws -> [Comment] {
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts/\(postID)/comments")!
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse, (200...209).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        let comments = try JSONDecoder().decode([Comment].self, from: data)
        print("Comments for \(postID): ", comments.count)
        return comments
    }
}
