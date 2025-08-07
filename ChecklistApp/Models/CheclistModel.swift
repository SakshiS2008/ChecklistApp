//
//  CheclistModel.swift
//  ChecklistApp
//
//  Created by sakshi shete on 06/08/25.
//

import Foundation
struct ChecklistModel: Codable {
    let checklist: Checklist
}

struct Checklist: Codable {
    let title: String
    let questions: [Question]
}

struct Question: Codable {
    let id: Int
    let question: String
    let options: [String]
}
