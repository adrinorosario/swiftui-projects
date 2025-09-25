//
//  ContentView.swift
//  Navigation
//
//  Created by Adrino Rosario on 09/09/24.
//

import SwiftUI

struct User: Hashable {
    let id: UUID
    let name: String
    let age: Int
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List(0..<100) { i in
                NavigationLink("Select \(i)", value: i)
            }
            .navigationDestination(for: Int.self) { selection in
                Text("You selected \(selection)")
            }
            .navigationDestination(for: User.self) { user in
                Text("This is user \(user.name)")
            }
            .navigationTitle("Navigation")
            .navigationBarTitleDisplayMode(.automatic)
            .toolbarBackground(.blue)
            .toolbarColorScheme(.dark)
            //.toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    ContentView()
}
