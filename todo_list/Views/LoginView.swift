//
//  LoginVIew.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import SwiftUI

struct LoginView: View {
    @StateObject var viewModel = LoginViewModel()
    var body: some View {
        NavigationView{
            VStack(spacing: 0){
                HeaderView(.login, title: "To Do List", subtitle: "Get things done!")
                Form(){
                   if !viewModel.errorMessage.isEmpty {
                       Section{
                           HStack{
                               Image(systemName: "exclamationmark.triangle.fill").padding()
                               Text(viewModel.errorMessage).foregroundColor(.red)
                           }
                    }}
                    Section{
                        TextField("Email", text: $viewModel.email).autocorrectionDisabled().autocapitalization(.none)
                        SecureField("Password", text: $viewModel.password)
                        ButtonView(title: "Log In"){
                            viewModel.login()
                        }
                    }
                }
                VStack{
                    Text("Do you haven't account?").font(.caption)
                    NavigationLink("Create an Account", destination: RegisterView()).foregroundColor(.pink)
                }.padding(.bottom, 20).padding(.top, 40)
            }.ignoresSafeArea(.keyboard)
        }
    }
}

#Preview {
    LoginView()
}
