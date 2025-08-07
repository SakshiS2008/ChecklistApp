//
//  UserResponse.swift
//  ChecklistApp
//
//  Created by sakshi shete on 06/08/25.
//

import Foundation
struct UserResponse: Codable {
    
    var name: String
    var completionTime: Date
    var answers: [Int: String]
    
}
