//
//  NewItemViewModel.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import Foundation
internal import Combine
import FirebaseAuth
import FirebaseFirestore

class NewItemViewModel: ObservableObject {
    @Published var title: String = ""
    @Published var isAlert: Bool = false
    @Published var dueDate: Date = Date()
    init(){}
    
    func save(isBinded: () -> Void){
        guard canSave else { return }
        guard let userID = Auth.auth().currentUser?.uid else { return }
        let newTodoItem = ToDoItem(
            id: UUID().uuidString,
            title: title,
            dueDate: dueDate.timeIntervalSince1970,
            created: Date().timeIntervalSince1970,
            isDone: false
        )
        let db = Firestore.firestore()
        db.collection("users")
            .document(userID)
            .collection("todos")
            .document(newTodoItem.id)
            .setData(newTodoItem.asDictionary())
        isBinded()
    }
    
    var canSave: Bool {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else {
            return false
        }
        guard dueDate >= Date().addingTimeInterval(-8600) else {
            return false
        }
        return true
    }
}
