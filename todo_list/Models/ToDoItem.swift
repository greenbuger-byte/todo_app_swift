//
//  ToDoItem.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import Foundation
struct ToDoItem: Codable, Identifiable {
    let id: String
    let title: String
    let dueDate: TimeInterval
    let created: TimeInterval
    var isDone: Bool
    
    mutating func setDone(_ status: Bool) {
        isDone = status
    }
}
