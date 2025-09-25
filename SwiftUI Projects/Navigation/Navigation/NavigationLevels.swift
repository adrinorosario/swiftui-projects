//
//  NavigationLevels.swift
//  Navigation
//
//  Created by Adrino Rosario on 09/09/24.
//

import SwiftUI

//easy option
@Observable
class PathStore {
    var path: [Int] {
        didSet {
            save()
        }
    }
    
    //creating a path
    private let savePath = URL.documentsDirectory.appending(path: "SavedPath")
    
    //loading the data out of the disk and putting it back into the path array
    init() {
        if let data = try? Data(contentsOf: savePath) {
            if let decoded = try? JSONDecoder().decode([Int].self, from: data) {
                path = decoded
                return
            }
        }
        path = []
    }
    
    func save() {
        do {
            let data = try JSONEncoder().encode(path)
            try data.write(to: savePath)
        } catch {
            print("Failed to save navigation data")
        }
    }
}

struct DetailView: View {
    let number: Int
    @Binding var path: [Int]
    
    var body: some View {
        NavigationLink("Go to random number", value: Int.random(in: 1...1000))
            .navigationTitle("Number \(number)")
            .toolbar {
                Button("Home") {
                    path.removeAll()
                }
            }
    }
}

struct NavigationLevels: View {
    @State private var path = PathStore()
    var body: some View {
        NavigationStack(path: $path.path) {
            DetailView(number: 0, path: $path.path)
                .navigationDestination(for: Int.self) { i in
                    DetailView(number: i, path: $path.path)
                }
        }
    }
}

#Preview {
    NavigationLevels()
}
