//
//  iSpendApp.swift
//  iSpend
//
//  Created by Adrino Rosario on 02/09/24.
//

import SwiftUI

@main
struct iSpendApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

//
//  ContentView.swift
//  iSpend
//
//  Created by Adrino Rosario on 02/09/24.
//

//import SwiftUI
//
//struct User: Codable {
//    var firstName: String
//    var lastName: String
//}
//
//struct ContentView: View {
//    //@State private var tapCount = UserDefaults.standard.integer(forKey: "Tap")
//    @State private var user = User(firstName: "Adrino", lastName: "Rosario")
//    
//    @AppStorage("tap") private var tapCount = 0
//    var body: some View {
//        Button("Tap count: \(tapCount)") {
//            tapCount += 1
//            
//            //UserDefaults.standard.set(tapCount, forKey: "Tap")
//        }
//        
//        Button("Save User") {
//            let encoder = JSONEncoder()
//            
//            if let data = try? encoder.encode(user) {
//                UserDefaults.standard.setValue(data, forKey: "UserData")
//            }
//        }
//    }
//}
//
//#Preview {
//    ContentView()
//}

