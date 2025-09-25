//
//  ContentView.swift
//  WordScramble
//
//  Created by Adrino Rosario on 26/07/24.
//

import SwiftUI

struct ContentView: View {
    
    @State private var usedWords = [String]()
    @State private var rootWord = ""
    @State private var newWord = ""
    @State private var score = 0
    @State private var newWordSize = 0
    
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    @State private var showingError = false
    
    var body: some View {
        
        NavigationStack {
            List {
                Section {
                    TextField("Enter your word", text: $newWord)
                        .textInputAutocapitalization(.never)
                }
                
                Section {
                    Text("Your score: \(score)")
                        .font(.title2)
                        .fontWeight(.medium)
                        .fontWidth(.standard)
                    ForEach(usedWords, id: \.self) { word in
                        HStack {
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("\(word), \(word.count) letters")
                    }
                }
            }
            .navigationTitle(rootWord)
            .onSubmit(addNewWord)
            .onAppear(perform: startGame)
            .toolbar {
                Button("Reset", action: startGame)
            }
            
            .alert(errorTitle, isPresented: $showingError) { } message: {
                Text(errorMessage)
            }
        }
    }
    
    
    func addNewWord() {
        let answer = newWord.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard answer.count > 0 else { return }
        
        guard isOriginal(word: answer) else {
            wordError(title: "Word used already", message: "Be more original")
            return
        }
        
        guard isPossible(word: answer) else {
            wordError(title: "Word not possible", message: "You can't spell that word from \(rootWord)")
            return
        }
        
        guard isReal(word: answer) else {
            wordError(title: "Word not recognised", message: "You can just make them up")
            return
        }
        
        guard wordSizeCheck(word: answer) else {
            wordError(title: "Too short", message: "Word must be of 4 characters or more")
            return
        }
        
        guard isSameWord(word: answer) else {
            wordError(title: "Nice try", message: "Cannot use the same word")
            return
        }
        
        withAnimation {
            usedWords.insert(answer, at: 0) //shows recently added words at the begining
        }
        calculateScore()
        newWord = ""
    }
    
    
    func startGame() {
        if let startWordsURL = Bundle.main.url(forResource: "start", withExtension: "txt") {
            if let startWords = try? String(contentsOf: startWordsURL) {
                let allWords = startWords.components(separatedBy: "\n")
                rootWord = allWords.randomElement() ?? "proscenium"
                usedWords = []
                score = 0
                newWordSize = 0
                return
            }
        }
        
        fatalError("Could not load start.txt from bundle.")
    }
    
    func calculateScore() {
        if newWordSize < 1 {
            if newWord.count > newWordSize {
                score += 1
            }
        } else {
            if newWord.count > newWordSize {
                score += 1
            }
            score += 1
        }
        newWordSize = newWord.count
    }
    
    func isOriginal(word: String) -> Bool {
        !usedWords.contains(word)
    }
    
    func isPossible(word: String) -> Bool {
        var tempWord = rootWord
        
        for letter in word {
            if let pos = tempWord.firstIndex(of: letter) {
                tempWord.remove(at: pos)
            } else {
                return false //word is not possible
            }
        }
        return true // the word was possible
    }
    
    func isReal(word: String) -> Bool {
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
        
        return misspelledRange.location == NSNotFound
    }
    
    func wordSizeCheck(word: String) -> Bool {
        if word.count <= 3 {
            return false
        }
        return true
    }
    
    func isSameWord(word: String) -> Bool {
        if word == rootWord {
            return false
        }
        return true
    }
    
    func wordError(title: String, message: String) {
        errorTitle = title
        errorMessage = message
        showingError = true
    }
}

#Preview {
    ContentView()
}

