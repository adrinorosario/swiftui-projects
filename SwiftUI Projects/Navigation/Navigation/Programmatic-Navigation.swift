//
//  Programmatic-Navigation.swift
//  Navigation
//
//  Created by Adrino Rosario on 09/09/24.
//

import SwiftUI

struct Programmatic_Navigation: View {
    
    @State private var path = [Int]()
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                
                Text("Tap Show 32")
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                        Button("Show 32") {
                            path = [32]
                        }
                    }
                }
                
                Text("Tap Show 65")
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Show 65") {
                                path.append(65)
                            }
                        }
                    }
                
                Button("Show 32 then 65") {
                    path = [32, 65, 78]
                }
            }
            .navigationDestination(for: Int.self) { selection in
                Text("You selected \(selection)")
            }
        }
    }
}

#Preview {
    Programmatic_Navigation()
}
