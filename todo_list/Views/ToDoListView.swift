import SwiftUI
import FirebaseFirestore

struct ToDoListView: View {
    @StateObject private var viewModel: ToDoListViewModel
    @FirestoreQuery var items: [ToDoItem]

    init(userID currentUserId: String){
        self._viewModel = StateObject(wrappedValue: ToDoListViewModel(userId: currentUserId))
        self._items = FirestoreQuery(collectionPath: "/users/\(currentUserId)/todos")
    }
    var body: some View {
        NavigationStack {
            NavigationView(){
                VStack{
                    List(items){ item in
                        ToDoItemView(todoItem: item).swipeActions(){
                            Button{
                                viewModel.delete(deleteID: item.id)
                            } label: {
                                Text("Delete").foregroundColor(.pink)
                            }
                        }
                    }
                }
            }.navigationTitle("To Do list").toolbar{
                Button{
                    viewModel.isPresented = true
                } label: {
                    Image(systemName: "plus")
                }
            }.sheet(isPresented: $viewModel.isPresented){
                NewItemView(newItemPresented: $viewModel.isPresented)
            }
        }
    }
}

#Preview {
    ToDoListView(userID: "W8ac8RqXjRdTKCdOJtyph69heqF3")
}
