import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    var body: some View {
        NavigationView(){
            VStack{
                if let user = viewModel.user {
                    Image(systemName: "person.fill").resizable().aspectRatio(contentMode: .fit).frame(width: 125, height: 125).foregroundColor(.pink)
                        .border(.pink).cornerRadius(60).overlay(RoundedRectangle(cornerRadius: 60).stroke(.pink, lineWidth: 3)).padding(.bottom, 20)
                    VStack(alignment: .leading, spacing: 10){
                        HStack{
                            Text("Name: ").foregroundColor(.secondary)
                            Text(user.name).bold()
                        }
                        HStack{
                            Text("Email: ").foregroundColor(.secondary)
                            Text(user.email).bold()
                        }
                        HStack{
                            Text("Member Since: ").foregroundColor(.secondary)
                                Text("\(Date(timeIntervalSince1970: user.joinedDate).formatted(date: .abbreviated, time: .shortened))").bold()
                        }
                        ButtonView(title: "LogOut"){
                            viewModel.logOut()
                        }.padding(.top, 20)
                    }.padding(.horizontal, 20)
                    Spacer()
                }else{
                    VStack{
                        Text("Loading user...").font(.footnote).foregroundColor(.secondary)
                        ProgressView()
                    }.offset(y: -40)
                 
                }
            }.padding(.top, 60).onAppear{
                viewModel.fetchUser()
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
}
