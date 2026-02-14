//
//  ButtonView.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import SwiftUI

struct ButtonView: View {
    let title: String
    let action: () -> Void
    var body: some View {
        Button{
           action()
        } label: {
            ZStack{
                RoundedRectangle(cornerRadius: 20).foregroundColor(.pink)
                Text(title).foregroundColor(.white)
            }.frame(height: 40).bold()
        }
    }
}

#Preview {
    ButtonView(title: "LogIn") { print("action") }
}
