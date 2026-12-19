//
//  DefaultPostRepository.swift
//  SocialFeed-iOS
//
//  Created by Rebecca on 17/12/26.
//

import Foundation

struct DefaultPostRepository: PostRepository {
    private let apiService: APIService
    
    init(apiService: APIService = APIService()) {
        self.apiService = apiService
    }
    
    func fetchPosts() async throws -> [Post] {
        try await apiService.fetchPosts()
    }
    
    func fetchUsers() async throws -> [User] {
        try await apiService.fetchUsers()
    }
    
    func fetchComments(for postID: Int) async throws -> [Comment] {
        try await apiService.fetchComments(postID)
    }
    
    
}
