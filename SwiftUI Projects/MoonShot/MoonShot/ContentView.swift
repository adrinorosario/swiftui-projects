//
//  ContentView.swift
//  MoonShot
//
//  Created by Adrino Rosario on 06/09/24.
//

import SwiftUI



struct ContentView: View {
    
    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json") // you have to give the type because Decodable returns any type that conforms to Codable
    let missions: [Mission] = Bundle.main.decode("missions.json")
    
    let columns = [
        GridItem(.adaptive(minimum: 150))
    ]
    
    @State private var showingGrid = true
    
    var body: some View {
        NavigationStack {
            Group {
                if(showingGrid) {
                    GridLayoutView()
                } else {
                    ListLayoutView()
                }
            }
            .toolbar {
                Button {
                    withAnimation {
                        showingGrid.toggle()
                    }
                } label: {
                    Image(systemName: showingGrid ? "list.bullet.rectangle.fill" : "circle.grid.2x2")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
