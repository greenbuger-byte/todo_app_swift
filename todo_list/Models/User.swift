//
//  User.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import Foundation

struct User: Codable {
    
    let id: String
    let email: String
    let name: String
    let joinedDate: TimeInterval
}
