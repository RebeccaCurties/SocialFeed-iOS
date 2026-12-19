//
//  DependencyContainer.swift
//  SocialFeed-iOS
//
//  Created by Rebecca on 17/12/26.
//

import Foundation

@MainActor
final class DependencyContainer {
    let fetchFeedUseCase: FetchFeedUseCase
    
    init() {
        let networkClient = NetworkClient()
        let apiService = APIService(networkClient: networkClient)
        let postRepository = DefaultPostRepository(apiService: apiService)
        
        self.fetchFeedUseCase = FetchFeedUseCase(repository: postRepository)
    }
    
    func makePostViewController() -> PostViewController {
        let viewModel = PostViewModel(fetchFeedUseCase: fetchFeedUseCase)
        return PostViewController(viewModel: viewModel)
    }
    
    func makePostListView() -> PostListView {
        let viewModel = PostViewModel(fetchFeedUseCase: fetchFeedUseCase)
        return PostListView(viewModel: viewModel)
    }
}
