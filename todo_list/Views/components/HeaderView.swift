//
//  HeaderView.swift
//  todo_list
//
//  Created by Greenbug on 13.02.2026.
//

import SwiftUI

enum TypeOfHeader {
    case login, register
}

struct HeaderView: View {
    var typeOfHeader: TypeOfHeader = .login
    let title: String
    let subtitle: String
    init( _ typeOfHeader: TypeOfHeader = .login, title: String, subtitle: String){
        self.typeOfHeader = typeOfHeader
        self.title = title
        self.subtitle = subtitle
    }
    let typeOfHeaderList: Dictionary<TypeOfHeader, Array<CGFloat>> = [.login: [0,150,0,0], .register: [0,0,150,0]]
    var body: some View {
        VStack(spacing: 0){
            ZStack(){
                VStack(spacing: 0){
                    UnevenRoundedRectangle(topLeadingRadius: typeOfHeaderList[typeOfHeader]?[0] ?? 0, bottomLeadingRadius: typeOfHeaderList[typeOfHeader]?[1] ?? 0, bottomTrailingRadius: typeOfHeaderList[typeOfHeader]?[2] ?? 0, topTrailingRadius: typeOfHeaderList[typeOfHeader]?[3] ?? 0, style: .continuous).fill(Color.pink)
                }.frame(height: 250)
                VStack{
                    Text("\(title)")
                        .font(.system(size: 40))
                        .bold()
                        .foregroundColor(.white)
                    Text("\(subtitle)").foregroundStyle(.white)
                }.padding(.top, 40).rotationEffect(Angle(degrees: -5))
            }.ignoresSafeArea()
        }
        
        //.frame(minWidth: 4000, maxHeight: 400)
//            .offset(y: -100)
    }
}

#Preview {
    HeaderView(title: "", subtitle: "")
}
