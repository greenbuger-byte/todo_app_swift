//
//  MainViewModel.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//
internal import Combine
import Foundation
import FirebaseAuth

class MainViewModel: ObservableObject {
    @Published var currentUserId: String = ""
    private var handler: AuthStateDidChangeListenerHandle?
    init(){
        handler = Auth.auth().addStateDidChangeListener { _, user in
            DispatchQueue.main.async{
                self.currentUserId = user?.uid ?? ""
            }
        }
    }
    public var isSignIn: Bool {
        return Auth.auth().currentUser != nil
    }
}
