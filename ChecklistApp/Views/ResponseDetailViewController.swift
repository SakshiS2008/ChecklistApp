//
//  ResponseDetailViewController.swift
//  ChecklistApp
//
//  Created by sakshi shete on 06/08/25.
//

import UIKit

class ResponseDetailViewController: UIViewController {

    var userResponse: UserResponse!
    var checklist: Checklist?
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var answersTextView: UITextView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Checklist Details"
        showDetails()
    }

    private func showDetails() {
        
        nameLabel.text = "Name: \(userResponse.name)"

        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy 'at' h:mm a"
        timeLabel.text = "Time: \(formatter.string(from: userResponse.completionTime))"

        var answersText = ""

        for (questionID, answer) in userResponse.answers.sorted(by: { $0.key < $1.key }) {
            if let questionText = checklist?.questions.first(where: { $0.id == questionID })?.question {
                answersText += "Q\(questionID): \(questionText)\nAnswer: \(answer)\n\n"
            } else {
                answersText += "Q\(questionID): [Question not found]\nAnswer: \(answer)\n\n"
            }
        }

        answersTextView.text = answersText
    }
}
