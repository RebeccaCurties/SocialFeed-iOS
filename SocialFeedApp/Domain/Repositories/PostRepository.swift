//
//  PostRepository.swift
//  SocialFeed-iOS
//
//  Created by Rebecca on 17/12/26.
//

import Foundation

protocol PostRepository {
    func fetchPosts() async throws -> [Post]
    func fetchUsers() async throws -> [User]
    func fetchComments(for postID: Int) async throws -> [Comment]
}
