//
//  ContentView.swift
//  iSpend
//
//  Created by Adrino Rosario on 02/09/24.
//

import SwiftUI

struct SecondView: View {
    @Environment(\.dismiss) var dismiss
    let name: String
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, \(name)!")
            Button("Dismiss") {
                dismiss()
            }
        }
        .padding()
    }
}

struct SheetAndViews: View {
    @State private var numbers = [Int]()
    @State private var currentNumber = 1
    
    @State private var showingView = false
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(numbers, id:\.self) {
                        Text("Row \($0)")
                    }
                    .onDelete(perform: removeRows)
                }
                
                Button("Add number") {
                    numbers.append(currentNumber)
                    currentNumber += 1
                }
                
                Button("Show view") {
                    //show the second view
                    showingView.toggle()
                }
                .sheet(isPresented: $showingView, content: {
                    SecondView(name: "Adrino")
                })
            }
            .toolbar {
                EditButton()
            }
        }
    }
    
    func removeRows(at offsets: IndexSet) {
        numbers.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}


