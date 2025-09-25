//
//  NavigationPath.swift
//  Navigation
//
//  Created by Adrino Rosario on 09/09/24.
//

import SwiftUI

struct NavigationPath: View {
    
    @State private var title = "Editable"
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(1..<6){ i in
                    NavigationLink("Select number \(i)", value: i)
                }
                ForEach(6..<11) { i in
                    NavigationLink("Select string \(i)", value: String(i))
                }
            }
            .navigationDestination(for: Int.self) { selection in
                Text("You selected \(type(of: selection)) \(selection)")
            }
            .navigationDestination(for: String.self) { selection in
                Text("You selected \(type(of: selection)) \(selection)")
            }
            .navigationTitle($title)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    NavigationPath()
}
