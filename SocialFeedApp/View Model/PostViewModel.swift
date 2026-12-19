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
   
    private let fetchFeedUseCase: FetchFeedUseCase
    
    @Published private(set) var posts: [Post] = []
    @Published private(set) var users: [User] = []
    
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?
    
    init(fetchFeedUseCase: FetchFeedUseCase) {
        self.fetchFeedUseCase = fetchFeedUseCase
    }
    
    func loadFeed() async {
        isLoading = true
        errorMessage = nil
        defer {
            isLoading = false
        }
        
        do {
            let feedData = try await fetchFeedUseCase.execute()
            posts = feedData.posts
            users = feedData.users
        }catch is CancellationError {
            
        }catch{
            errorMessage = error.localizedDescription
        }
    }
}
