import SwiftUI
import FirebaseCore

@main
struct todo_listApp: App {
    init(){
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            MainView()
        }
    }
}
