//
//  RegisterView.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import SwiftUI

struct RegisterView: View {
    @StateObject var viewModel = RegisterViewModel()
    var body: some View {
        NavigationView{
            VStack(spacing: 0){
                HeaderView(.register, title: "To Do List", subtitle: "Create an account")
               Form(){
                   if !viewModel.errorMessage.isEmpty {
                       Section{
                           HStack{
                               Image(systemName: "exclamationmark.triangle.fill").padding()
                               Text(viewModel.errorMessage).foregroundColor(.red)
                           }
                    }}
                   
                   Section{
                       TextField("Name", text: $viewModel.name)
                                                  .autocorrectionDisabled()
                                                  .autocapitalization(.none)
                                          TextField("Email", text: $viewModel.email)
                                                  .autocorrectionDisabled()
                                                  .autocapitalization(.none)
                                          SecureField("Password", text: $viewModel.password)
                                               ButtonView(title: "Register"){
                                                   viewModel.register()
                                               }
                   }
                }
//                VStack{
//                    Text("Do you haven account?").font(.caption)
//                }.padding(.bottom, 20).padding(.top, 40)
            }.offset(y: -50).ignoresSafeArea(.keyboard)
        }
    }
}

#Preview {
    RegisterView()
}
