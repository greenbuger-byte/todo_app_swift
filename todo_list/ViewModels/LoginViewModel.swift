//
//  LoginViewModel.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//
internal import Combine
import FirebaseAuth

class LoginViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password: String = ""
    @Published var errorMessage: String = ""
    
    init(){}
    
    func login(){
        guard validate() else{ return }
        Auth.auth().signIn(withEmail: email, password: password)
    }
    
    private func validate() -> Bool{
        errorMessage = ""
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty, !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Please fill in all fields"
            return false
        }
        guard email.contains("@"), email.contains(".") else {
            errorMessage = "Email is incorrect"
            return false
        }
        return true
    }
}
