//
//  PersistenceManager.swift
//  ChecklistApp
//
//  Created by sakshi shete on 06/08/25.
//

import Foundation
class PersistenceManager {
    
    static let shared = PersistenceManager()
    private let key = "UserChecklistResponses"
    
    func saveResponses(_ responses: [UserResponse]) {
        if let data = try? JSONEncoder().encode(responses) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    func loadResponses() -> [UserResponse] {
        if let data = UserDefaults.standard.data(forKey: key),
           let responses = try? JSONDecoder().decode([UserResponse].self, from: data) {
            return responses
        }
        return []
    }
}
