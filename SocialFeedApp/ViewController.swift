//
//  ViewController.swift
//  SocialFeedApp
//
//  Created by Rebecca on 22/11/26.
//

import UIKit
//Dummy controller

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        Task {
            do {
                let apiService = APIService()
                let posts = try await apiService.fetchPosts()
                print("Posts count : ", posts.count)
            }catch {
                print("Something went wrong \(error)")
            }
        }
    }


}

