//
//  PostViewController.swift
//  SocialFeedApp
//
//  Created by Rebecca on 22/11/26.
//

import UIKit

class PostViewController: UIViewController {
    private let viewModel = PostViewModel()
    private let tableView = UITableView()
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private var postsTask: Task<Void, Never>?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Social Feed"
        
        setUpUI()
        fetchPosts()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        postsTask?.cancel()
        postsTask = nil
    }
    
    private func setUpUI() {
        view.backgroundColor = .systemBackground
        
        tableView.frame = view.bounds
        tableView.autoresizingMask = [
            .flexibleWidth, .flexibleHeight
        ]
        tableView.dataSource = self
        view.addSubview(tableView)
        
        activityIndicator.center = view.center
        view.addSubview(activityIndicator)
    }
    
    private func fetchPosts() {
        activityIndicator.startAnimating()
        
        postsTask = Task {
            await viewModel.fetchPosts()
            activityIndicator.stopAnimating()

            if Task.isCancelled {
                return
            }
            if let error = viewModel.errorMessage {
                showError(error)
            }else {
                tableView.reloadData()
            }
        }
    }
    
    private func showError(_ errorMessage: String) {
        let alert = UIAlertController(title: "Error", message: errorMessage, preferredStyle: .alert)
        alert.addAction(
            UIAlertAction(title: "OK", style: .default)
        )
        self.present(alert, animated: true)
    }
}

extension PostViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.posts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        
        let post = viewModel.posts[indexPath.row]
//        cell.textLabel?.text = post.title
//        cell.detailTextLabel?.text = post.body
//        cell.detailTextLabel?.numberOfLines = 2
        
        var content = cell.defaultContentConfiguration()
        content.text = post.title
        content.secondaryText = post.body
        content.secondaryTextProperties.numberOfLines = 2
        cell.contentConfiguration = content
        
        return cell
    }
}
