//
//  WordScrambleApp.swift
//  WordScramble
//
//  Created by Adrino Rosario on 26/07/24.
//

import SwiftUI

@main
struct WordScrambleApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

//func testBundles() {
//    if let fileUrl = Bundle.main.url(forResource: "somefile", withExtension: "txt"){
//        if let fileContents = try? String(contentsOf: fileUrl) {
//            // we loaded the file into a string
//        }
//    }
//}
//
//func testStrings() {
//    let inputString = "a b c"
//    let letters = inputString.components(separatedBy: " ")
//    let letter = letters.randomElement()?.trimmingCharacters(in: .whitespaces) ?? "Surprise"
//    
//    // checking for misspelled words
//    let word = "Swift"
//    let checker = UITextChecker()
//    
//    let range = NSRange(location: 0, length: word.utf16.count)
//    let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
//    
//    let allGood = misspelledRange.location == NSNotFound
//}
