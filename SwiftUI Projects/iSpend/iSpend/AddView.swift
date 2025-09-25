//
//  AddView.swift
//  iSpend
//
//  Created by Adrino Rosario on 04/09/24.
//

import SwiftUI

struct AddView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var type = "Personal"
    @State private var amount = 0.0
    @State private var currency = ""
    
    let types = ["Business", "Personal"]
    
    let currencyTypes: [String] = [
        "USD",  // US Dollar
        "EUR",  // Euro
        "GBP",  // British Pound
        "JPY",  // Japanese Yen
        "INR",  // Indian Rupee
        "AUD",  // Australian Dollar
        "CAD",  // Canadian Dollar
        "CNY",  // Chinese Yuan
        "CHF",  // Swiss Franc
        "ZAR",  // South African Rand
        "SGD"   // Singapore Dollar
    ]

    
    var expenses: Expenses
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                
                Picker("Type", selection: $type) {
                    ForEach(types, id: \.self) {
                        Text($0)
                    }
                }
                
                Picker("Currency", selection: $currency) {
                    ForEach(currencyTypes, id: \.self) {
                        Text($0)
                    }
                }
                
                TextField("Amount", value: $amount, format: .currency(code: currency))
                    .keyboardType(.decimalPad)
            }
            .navigationTitle("Add New Expense")
            .toolbar {
                Button("Save") {
                    let item = ExpenseItem(name: name, type: type, amount: amount)
                    expenses.items.append(item)
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    AddView(expenses: Expenses())
}
