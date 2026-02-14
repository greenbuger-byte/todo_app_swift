import Foundation
internal import Combine
import FirebaseFirestore
import FirebaseAuth

class ToDoListViewModel: ObservableObject {
    @Published var isPresented: Bool = false
    @Published var toDoItems: [ToDoItem] = []
    private let userId: String
    
    init( userId: String) {
        self.userId = userId
    }
    
    func delete(deleteID: String){
        let db = Firestore.firestore()
        db.collection("users").document(userId).collection("todos").document(deleteID).delete()
    }
}
