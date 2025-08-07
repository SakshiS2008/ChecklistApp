//
//  ChecklistQuestionViewController.swift
//  ChecklistApp
//
//  Created by sakshi shete on 06/08/25.
//

import UIKit

class ChecklistQuestionViewController: UIViewController {
    
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var optionsStackView: UIStackView!
    @IBOutlet weak var prevButton: UIButton!
    @IBOutlet weak var nextButton: UIButton!
    @IBOutlet weak var submitButton: UIButton!
    
    var viewModel: ChecklistViewModel!
    var currentQuestionIndex = 0
    var checklist: Checklist?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadCurrentQuestion()
        updateButtonStates()
    }
    
    private func loadCurrentQuestion() {
        guard let question = viewModel.checklist?.questions[currentQuestionIndex] else { return }
        questionLabel.text = "Q\(question.id)) \(question.question)"
        optionsStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        for option in question.options {
            let button = createRadioButton(title: option)
            optionsStackView.addArrangedSubview(button)
            
            if viewModel.userResponse.answers[question.id] == option {
                button.isSelected = true
            
            }
        }
    }
    
    private func createRadioButton(title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.label, for: .normal)
        button.contentHorizontalAlignment = .left
        button.addTarget(self, action: #selector(optionTapped(_:)), for: .touchUpInside)
        return button
    }
    
    @objc private func optionTapped(_ sender: UIButton) {
        for case let btn as UIButton in optionsStackView.arrangedSubviews {
            btn.isSelected = false
            
        }
        sender.isSelected = true
        
        if let selectedOption = sender.titleLabel?.text,
           let question = viewModel.checklist?.questions[currentQuestionIndex] {
            viewModel.userResponse.answers[question.id] = selectedOption
        }
        
        let totalQuestions = viewModel.checklist?.questions.count ?? 0
        submitButton.isEnabled = viewModel.userResponse.answers.count == totalQuestions
    }
    
    private func updateButtonStates() {
        prevButton.isEnabled = currentQuestionIndex > 0
        nextButton.isEnabled = currentQuestionIndex < ((viewModel.checklist?.questions.count ?? 1) - 1)
        submitButton.isEnabled = false
    }
    
    @IBAction func prevTapped(_ sender: UIButton) {
        if currentQuestionIndex > 0 {
            currentQuestionIndex -= 1
            loadCurrentQuestion()
            updateButtonStates()
        }
    }
    
    @IBAction func nextTapped(_ sender: UIButton) {
        if currentQuestionIndex < ((viewModel.checklist?.questions.count ?? 1) - 1) {
            currentQuestionIndex += 1
            loadCurrentQuestion()
            updateButtonStates()
        }
    }
    
    @IBAction func submitTapped(_ sender: UIButton) {
        
        viewModel.saveResponse()
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let savedVC = storyboard.instantiateViewController(withIdentifier: "SavedResponsesViewController") as? SavedResponsesViewController {
            
            savedVC.viewModel = viewModel
            navigationController?.pushViewController(savedVC, animated: true)
        }}
    
}
