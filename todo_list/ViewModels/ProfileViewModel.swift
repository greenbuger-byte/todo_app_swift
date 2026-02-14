import Foundation
internal import Combine
import FirebaseAuth
import FirebaseFirestore

class ProfileViewModel: ObservableObject {
    @Published var user: User?
    init(){}
    
    func fetchUser(){
        guard let userId = Auth.auth().currentUser?.uid else {
            print("Error to load user auth")
            return
        }
        let db = Firestore.firestore()
        db.collection("users").document(userId).getDocument {[weak self] snapshot, error in
            print(snapshot?.data() as Any)
            guard let data  = snapshot?.data(), error == nil else {
                print("Error to load user data")
                return
            }
            DispatchQueue.main.async {
                self?.user = User(
                    id: data["id"] as? String ?? "",
                    email: data["email"] as? String ?? "",
                    name: data["name"] as? String ?? "",
                    joinedDate: data["joinedDate"] as? TimeInterval ?? 0,
                )
            }
        }
    }
    func logOut(){
        try? Auth.auth().signOut()
    }
}
