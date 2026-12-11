//
//  PostViewModel.swift
//  SocialFeedApp
//
//  Created by Rebecca on 22/11/26.
//

import Foundation
import Combine

@MainActor
final class PostViewModel: ObservableObject {
   
    private let apiService = APIService()
    
    @Published private(set) var posts: [Post] = []
    @Published private(set) var users: [User] = []
    
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?
    
    func fetchPosts() async {
        isLoading = true
        errorMessage = nil
        do {
            posts = try await apiService.fetchPosts()
        }catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    func loadDashboard() async {
        isLoading = true
        errorMessage = nil
        
        do {
            async let fetchedPosts = apiService.fetchPosts()
            async let fetchedUsers = apiService.fetchUsers()
            
            let (posts, users) = try await (fetchedPosts, fetchedUsers)
            print("Loading dashboard : post ", posts.count)
            print("Loading dashboard: users ", users.count)
            self.posts = posts
            self.users = users
        }catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    func fetchCommentsForPosts(postIDs: [Int]) async throws -> [[Comment]] {
        return try await withThrowingTaskGroup(of: [Comment].self) { group in
            for postID in postIDs {
                group.addTask {
                    try await self.apiService.fetchComments(postID)
                }
            }
            var allComments: [[Comment]] = []
            for try await comments in group {
                allComments.append(comments)
            }
            return allComments
        }
    }
}
