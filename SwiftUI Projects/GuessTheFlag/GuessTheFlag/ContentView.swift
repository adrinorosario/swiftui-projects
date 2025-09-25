//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Adrino Rosario on 19/07/24.
//

import SwiftUI

struct FlagImage: ViewModifier {
    func body(content: Content) -> some View {
        content
            .clipShape(.capsule)
            .shadow(radius: 5)
    }
}

extension View {
    func flagImage() -> some View {
        modifier(FlagImage())
    }
}

struct ContentView: View {
    
    @State var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Monaco", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State var correctAnswer = Int.random(in: 0...2)
    
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var currentScore = 0
    
    @State private var rotationDegree = 0.0
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .cyan, .mint, .teal], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                Text("Guess the flag")
                    .font(.title.weight(.bold))
                    .foregroundStyle(.black)
                    .fontDesign(.monospaced)
                Spacer()
                VStack (spacing: 30) {
                    VStack {
                        Text("Tap the flag of")
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                            .fontWeight(.heavy)
                        Text(countries[correctAnswer])
                            .foregroundStyle(.black)
                            .fontDesign(.rounded)
                            .fontWeight(.bold)
                            .font(.largeTitle)
                    }
                    ForEach(0..<3) { number in
                        Button {
                            flagTapped(number)
                        }
                        label: {
                            Image(countries[number])
                                .flagImage()
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.ultraThinMaterial)
                .clipShape(.rect(cornerRadius: 30))
                
                Spacer()
                Spacer()
                
                Text("Score: \(currentScore)")
                    .font(.title.weight(.semibold))
                    .fontDesign(.rounded)
                
                Spacer()
            }
            .padding()
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            Text("Your score is \(currentScore)")
        }
    }
    
    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
            currentScore += 1
        } else {
            scoreTitle = "Wrong"
        }
        showingScore = true
    }
    
    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
}

#Preview {
    ContentView()
}
