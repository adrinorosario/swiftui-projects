//
//  ContentView.swift
//  Brain Game
//
//  Created by Adrino Rosario on 23/07/24.
//

import SwiftUI

struct ContentView: View {
    @State private var moves = ["🪨", "📜", "✂️"]
    @State private var winningMove = ["📜", "✂️", "🪨"]
    @State private var losingMove = ["✂️", "🪨", "📜"]
    
    @State private var appChoice = Int.random(in: 0..<3)
    @State private var shouldWin = Bool.random()
    
    @State private var userScore: Int = 0
    
    @State private var resultMessage: String = ""
    @State private var resultMessageDescription: String = "Look closer"
    @State private var showResultMessage: Bool = false
    
    var body: some View {
        ZStack {

            LinearGradient(colors: [.blue, .white], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack {
                Spacer()
                
                Text("Score: \(userScore)")
                    .font(.system(size: 35))
                    .fontDesign(.monospaced)
                
                Spacer()
                
                VStack(spacing: 20){
                    
                    Text("App's Choice: ")
                        .font(.system(size: 25))
                        .fontDesign(.monospaced)
                    
                    Text(moves[appChoice])
                        .font(.system(size: 150))
                    
                    Text("You should \(Text(shouldWin ? "Win":"Lose").fontWeight(.heavy))")
                        .font(.system(size: 30))
                        .fontDesign(.monospaced)
                
                    VStack(spacing: 10) {
                        Text("Make your move:")
                            .font(.system(size: 20))
                            .fontDesign(.monospaced)
                        
                        HStack(alignment: .center, spacing: 40){
                            ForEach(moves, id: \.self) { move in
                                Button("\(move)") {
                                    userMoveTapped(move)
                                }
                                .buttonBorderShape(.roundedRectangle)
                                .font(.system(size: 65))
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .background(.ultraThinMaterial)
                        .clipShape(.rect(cornerRadius: 15))
                        .padding(15)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(LinearGradient(colors: [.yellow, .cyan,], startPoint: .topLeading, endPoint: .bottomTrailing))
                .clipShape(.rect(cornerRadius: 20))

                
                Spacer()
                Spacer()
            }
            .padding(20)
        }
        .alert(resultMessage, isPresented: $showResultMessage) {
            Button("Keep playing", action: nextRound)
        } message: {
            Text("\(resultMessageDescription)")
        }
        
    }
    
    func userMoveTapped(_ move: String) {
//        if move == moves[appChoice] {
//            userScore += 1
//        }
//        moves.shuffle()
        switch(shouldWin) {
        case true:
            if move == moves[appChoice] {
                resultMessage = "It's a draw. Replay the point"
            } else {
                if move == winningMove[appChoice] {
                    resultMessage = "You win, good job"
                    resultMessageDescription = ""
                    userScore += 1
                } else {
                    resultMessage = "You lose, try again"
                }
            }
        case false:
            if move == moves[appChoice] {
                resultMessage = "It's a draw. Replay the point"
            } else {
                if move == losingMove[appChoice] {
                    resultMessage = "You win, good job"
                    resultMessageDescription = ""
                    userScore += 1
                } else {
                    resultMessage = "You lose, try again"
                }
            }
        }
        showResultMessage = true
    }
    
    func nextRound() {
        appChoice = Int.random(in: 0..<3)
        moves.reverse()
        winningMove.reverse()
        losingMove.reverse()
        shouldWin = Bool.random()
    }
}

#Preview {
    ContentView()
}
