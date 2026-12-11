//
//  User.swift
//  SocialFeedApp
//
//  Created by Rebecca on 22/11/26.
//

struct User: Codable, Identifiable, Sendable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
