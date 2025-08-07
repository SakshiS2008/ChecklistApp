//
//  SavedResponsesViewController.swift
//  ChecklistApp
//
//  Created by sakshi shete on 06/08/25.
//

import UIKit

class SavedResponsesViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
    private var savedResponses: [UserResponse] = []
    var viewModel : ChecklistViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Saved Responses"
        tableView.delegate = self
        tableView.dataSource = self
        tableView.tableFooterView = UIView()
        loadResponses()
    }
    
    private func loadResponses() {
        savedResponses = PersistenceManager.shared.loadResponses()
        tableView.reloadData()
    }
}

extension SavedResponsesViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return savedResponses.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let response = savedResponses[indexPath.row]
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "cell")
        cell.textLabel?.text = response.name
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, h:mm a"
        cell.detailTextLabel?.text = "Submitted: \(formatter.string(from: response.completionTime))"
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
            guard let detailVC = storyboard.instantiateViewController(withIdentifier: "ResponseDetailViewController") as? ResponseDetailViewController else {
                return
            }

            detailVC.userResponse = savedResponses[indexPath.row]
            detailVC.checklist = viewModel?.checklist
            navigationController?.pushViewController(detailVC, animated: true)
    }
}
