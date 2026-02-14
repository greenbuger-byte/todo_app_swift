
import SwiftUI

struct ToDoItemView: View {
    @StateObject private var viewModel = ToDoItemViewModel()
    let todoItem: ToDoItem
    var body: some View {
        HStack{
            VStack(alignment: .leading){
                Text(todoItem.title).font(.headline)
                Text("\(Date(timeIntervalSince1970: todoItem.dueDate).formatted(date: .abbreviated, time: .shortened))")
            }.font(.footnote).foregroundColor(.secondary)
            Spacer()
            Button{
                viewModel.toogleIsDone(todoItem: todoItem)
            } label: {
                Image(systemName: todoItem.isDone ? "checkmark.circle.fill" : "circle").foregroundColor(.pink)
            }
        }.opacity(todoItem.isDone ? 0.3: 1)
        
    }
}

#Preview {
    ToDoItemView(todoItem: ToDoItem(id: "1", title: "1", dueDate: Date().timeIntervalSince1970, created: Date().timeIntervalSince1970, isDone: true))
}
