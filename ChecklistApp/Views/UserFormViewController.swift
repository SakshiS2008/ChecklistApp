//
//  UserFormViewController.swift
//  ChecklistApp
//
//  Created by sakshi shete on 06/08/25.
//

import UIKit

class UserFormViewController: UIViewController {

    @IBOutlet weak var nameLabel: UILabel!

    @IBOutlet weak var nameTextField: UITextField!
    
    @IBOutlet weak var timePicker: UIDatePicker!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        nameTextField.delegate = self
    }

    @IBAction func goButtonTapped(_ sender: UIButton) {
        guard let name = nameTextField.text, !name.isEmpty else {
            showAlert(message: "Please enter your name.")
            return
        }

        let viewModel = ChecklistViewModel()
        viewModel.userResponse.name = name
        viewModel.userResponse.completionTime = timePicker.date
        
        viewModel.loadChecklist { success in
            if success {
                DispatchQueue.main.async {
                    let vc = self.storyboard?.instantiateViewController(withIdentifier: "ChecklistQuestionViewController") as! ChecklistQuestionViewController
                    vc.viewModel = viewModel
                    self.navigationController?.pushViewController(vc, animated: true)
                }
            }
        }
    }

    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Missing Info", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension UserFormViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
