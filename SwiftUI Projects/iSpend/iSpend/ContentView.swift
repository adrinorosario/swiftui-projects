//
//  ContentView.swift
//  iSpend
//
//  Created by Adrino Rosario on 02/09/24.
//

import Observation
import SwiftUI

struct ExpenseItem: Identifiable, Codable { //to make it identifiable uniquely, should contain atleast one property of type UUIDsas
    var id = UUID()
    var name: String
    var type: String
    var amount: Double
}

@Observable
class Expenses: ObservableObject {
    var items = [ExpenseItem]() {
        didSet { //this only saving, we are not loading the data again and reading it
            if let encoded = try? JSONEncoder().encode(items) {
                UserDefaults.standard.set(encoded, forKey: "Items")
            }
        }
    }
    
    //attempt to read the same key from user defaults, create an instance and decode the JSON, then convert the UserDefaults data into an array of ExpenseItems object and then put it into the items array
    init() {
        if let savedItems = UserDefaults.standard.data(forKey: "Items") {
            if let decodedItems = try? JSONDecoder().decode([ExpenseItem].self, from: savedItems) { // .self here means we are referring to the type itself; give me an array of type ExpenseItem. 
                items = decodedItems
                return
            }
        }
        items = []
    }
}

struct ContentView: View {
    @State private var showingAddExpense = false
    
    @StateObject private var expenses = Expenses()
    
    var body: some View {
        NavigationStack {
            
            List {
                Section("Business Expenses") {
                    ForEach(expenses.items, id: \.id) { item in
                        if(item.type == "Business") {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(item.name)
                                        .font(.headline)
                                    
                                    Text(item.type)
                                        .font(.headline)
                                }
                                Spacer()
                                Text(item.amount, format: .currency(code: "USD"))
                                    .fontDesign(.monospaced)
                                    .font(.headline)
                            }
                        }
                    }
                    .onDelete(perform: { indexSet in
                        removeItems(at: indexSet)
                    })
                }
                Section("Personal Expenses") {
                    ForEach(expenses.items, id: \.id) { item in
                        if(item.type == "Personal") {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(item.name)
                                        .font(.headline)
                                    
                                    Text(item.type)
                                        .font(.headline)
                                }
                                Spacer()
                                Text(item.amount, format: .currency(code: "USD"))
                                    .fontDesign(.monospaced)
                                    .font(.headline)
                            }
                        }
                    }
                    .onDelete(perform: { indexSet in
                        removeItems(at: indexSet)
                    })
                }
            }
            .navigationTitle("iSpend")
            .toolbar {
                Button("Add expense", systemImage: "plus") {
                    showingAddExpense.toggle()
                }
            }
            .sheet(isPresented: $showingAddExpense, content: {
                AddView(expenses: expenses)
            })
        }
    }
    
    func removeItems(at offsets: IndexSet) {
        expenses.items.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
