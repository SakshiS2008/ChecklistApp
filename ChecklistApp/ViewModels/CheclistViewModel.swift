//
//  CheclistViewModel.swift
//  ChecklistApp
//
//  Created by sakshi shete on 06/08/25.
//

import Foundation
class ChecklistViewModel {
    
    var checklist: Checklist?
    var userResponse = UserResponse(name: "", completionTime: Date(), answers: [:])
    
    func loadChecklist(completion: @escaping (Bool) -> Void) {
        guard let url = Bundle.main.url(forResource: "checklist", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let model = try? JSONDecoder().decode(ChecklistModel.self, from: data) else {
            completion(false)
            return
        }
        self.checklist = model.checklist
        print(model)
        completion(true)
    }
    
    func saveResponse() {
        var responses = PersistenceManager.shared.loadResponses()
        responses.append(userResponse)
        PersistenceManager.shared.saveResponses(responses)
    }
}
