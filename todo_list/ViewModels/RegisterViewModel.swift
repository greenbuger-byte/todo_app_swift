//
//  RegisterViewModel.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

internal import Combine
import FirebaseAuth
import FirebaseFirestore

class RegisterViewModel: ObservableObject {

    @Published var email: String = ""
    @Published var password: String = ""
    @Published var name: String = ""
    @Published var errorMessage = ""
    
    init(){}
    
    func register() {
        guard validateRegister() else { return }
        Auth.auth().createUser(withEmail: email, password: password){ result, error in
            guard let userId = result?.user.uid else{
                return
            }
            self.insertUserRecord(id: userId)
        }
    }
    
    private func insertUserRecord(id: String) {
       let newUser = User(id: id, email: email, name: name, joinedDate: Date().timeIntervalSince1970)
        let db = Firestore.firestore()
        db.collection("users")
            .document(id)
            .setData(newUser.asDictionary())
    }
    
    private func validateRegister() -> Bool{
        errorMessage = ""
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.trimmingCharacters(in: .whitespaces).isEmpty,
              !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Fields is empty"
            return false
        }
        guard email.contains("@"), email.contains(".") else{
            errorMessage = "Invalid email"
            return false
        }
        guard password.count >= 6 else{
            errorMessage = "Password is must be longer than 6 characters"
            return false
        }
        
        guard name.count >= 3 else{
            errorMessage = "Name is must be longer than 3 characters"
            return false
        }
        
        return true
    }
}
