//
//  FetchFeedUseCase.swift
//  SocialFeed-iOS
//
//  Created by Rebecca on 17/12/26.
//

import Foundation

//Dependency inversion
//The use case shouldn't care which repository implementation it receives.

struct FetchFeedUseCase {
    private let repository: PostRepository
    init(repository: PostRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> FeedData {
        async let posts = repository.fetchPosts()
        async let users = repository.fetchUsers()
        
        let (fetchedPosts, fetchedUsers) = try await (posts, users)
        return FeedData(posts: fetchedPosts, users: fetchedUsers)
    }
}

struct FeedData {
    let posts: [Post]
    let users: [User]
}
