//
//  ListLayoutView.swift
//  MoonShot
//
//  Created by Adrino Rosario on 08/09/24.
//

import SwiftUI

struct ListLayoutView: View {
    
    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json") // you have to give the type because Decodable returns any type that conforms to Codable
    let missions: [Mission] = Bundle.main.decode("missions.json")
    
    let columns = [
        GridItem(.adaptive(minimum: 150))
    ]

    
    var body: some View {
        NavigationStack {
            
            List {
                    ForEach(missions) { mission in
                        NavigationLink {
                            MissionView(mission: mission, astronauts: astronauts)
                        } label: {
                            HStack {
                                Image(mission.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 50, height: 50)
                                    .padding(.horizontal)
                                 
                                VStack {
                                    Text(mission.displayName)
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                    
                                    Text(mission.formattedLaunchDate)
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.4))
                                }
                                .padding()
                                .frame(maxWidth: 800)
                                .clipShape(.rect(cornerRadius: 30))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 0)
                                        .stroke(.secondary.opacity(0.7))
                                )
                                .background(.lightBackground)
                            }
                            .clipShape(.rect(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(.secondary)
                            )
                        }
                    }
                .padding([.horizontal, .bottom])
            }
            .navigationTitle("MoonShot")
            .listStyle(.inset)
            .preferredColorScheme(.dark)
            .background(.darkBackground)
        }
    }
}

#Preview {
    ListLayoutView()
}
