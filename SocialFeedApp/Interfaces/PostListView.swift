//
//  PostListView.swift
//  SocialFeedApp
//
//  Created by Rebecca on 22/11/26.
//

import SwiftUI

struct PostListView: View {
    @StateObject private var viewModel: PostViewModel
    
    init(viewModel: PostViewModel){
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading Posts...")
                }else if let error = viewModel.errorMessage{
                    Text(error)
                        .foregroundColor(.red)
                }else{
                    List(viewModel.posts, id: \.id) { post in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(post.title)
                                .font(.headline)
                            Text(post.body)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
            .navigationTitle("Social Feed")
        }
        .task {
            await viewModel.loadFeed()
        }
    }
}

#Preview {
    DependencyContainer().makePostListView()
}
