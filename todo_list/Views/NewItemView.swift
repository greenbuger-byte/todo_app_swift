//
//  NewItemView.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import SwiftUI

struct NewItemView: View {
    @StateObject private var viewModel = NewItemViewModel()
    @Binding var newItemPresented: Bool
    var body: some View {
        VStack{
            Text("New Item").font(.system(size: 32)).bold().padding(.top, 50)
        }
        Form{
            TextField("Title", text: $viewModel.title ).textFieldStyle(DefaultTextFieldStyle())
            DatePicker("Due Date", selection: $viewModel.dueDate).datePickerStyle(GraphicalDatePickerStyle())
            ButtonView(title: "Create task"){
                if viewModel.canSave {
                    viewModel.save{
                        newItemPresented = false
                    }
                }else{
                    viewModel.isAlert = true
                }
                
            }
        }.alert(isPresented: $viewModel.isAlert ){
            Alert(title: Text("Error"), message: Text("Please fill in the title, and due date correctly"))
        }
    }
}

#Preview {
    NewItemView(newItemPresented: Binding(get: {
        true
    }, set: {_ in }))
}
