//
//  Comment.swift
//  SocialFeedApp
//
//  Created by Rebecca on 23/11/26.
//

struct Comment: Codable, Identifiable, Sendable {
    let id: Int
    let postId: Int
    let name: String
    let email: String
    let body: String
}
