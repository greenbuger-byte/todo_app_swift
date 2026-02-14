//
//  ToDoItemViewModel.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import Foundation
internal import Combine
import FirebaseFirestore
import FirebaseAuth

class ToDoItemViewModel: ObservableObject {
    init(){}
    
    func toogleIsDone(todoItem: ToDoItem){
        var toDoItemCopy = todoItem
        toDoItemCopy.setDone(!todoItem.isDone)
        let db = Firestore.firestore()
        let userUid = Auth.auth().currentUser?.uid
        guard let userID = userUid else {return}
        db.collection("users").document(userID).collection("todos").document(todoItem.id).setData(toDoItemCopy.asDictionary())
        
    }
}
