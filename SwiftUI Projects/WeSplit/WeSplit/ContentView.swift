//
//  ContentView.swift
//  WeSplit
//
//  Created by Adrino Rosario on 17/07/24.
//

import SwiftUI

struct ContentView: View {
    @State private var numberOfPersons = 2
    @State private var checkAmount = 0.0
    @State private var tipPercentage = 20
    @FocusState private var amountIsFocused: Bool
    
    
    private var totalPerPerson: (Double, Double) {
        let peopleCount = Double(numberOfPersons + 2) //since the index in the picker starts from  0 but shows the value 2, we add two more to the peoplecount
        let tipSelection = Double(tipPercentage)
        
        let tipValue = checkAmount / 100 * tipSelection
        let grandTotal = checkAmount + tipValue
        let amountPerPerson = grandTotal/peopleCount
        
        return (amountPerPerson, grandTotal)
    }
    
    let tip_percentages = [0, 5, 10, 15, 25]
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Check amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "EUR"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
                    Picker("Number of people", selection: $numberOfPersons) {
                        ForEach(2..<100){
                            Text("\($0) people")
                        }
                    } .pickerStyle(.menu)
                }
                
                Section("How much do you want to tip?") {
                    Picker("Tip percentage", selection: $tipPercentage){
                        ForEach(0..<101){
                            Text($0, format: .percent)
                                .foregroundColor($0==0 ? .red : .blue)
                        }
                    } .pickerStyle(.navigationLink)
                        .foregroundColor(.black)
                } .headerProminence(.increased)
                
                Section("Grand total"){
                    Text(totalPerPerson.1, format: .currency(code: Locale.current.currency?.identifier ?? "EUR"))
                }
                
                Section("Amount per person") {
                    //set this to numberOfPersons to clarify the working of number of persons picker value
                    Text(totalPerPerson.0, format: .currency(code: Locale.current.currency?.identifier ?? "EUR"))
                }
            }.headerProminence(.increased)
            .navigationTitle("WeSplit")
            .navigationBarTitleDisplayMode(/*@START_MENU_TOKEN@*/.automatic/*@END_MENU_TOKEN@*/)
            .toolbar {
                if amountIsFocused { //want to show the button only when the textfield is currently active
                    Button("Done") {
                        amountIsFocused = false //keyboard gets dismissed
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
