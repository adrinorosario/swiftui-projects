//
//  ContentView.swift
//  Unito
//
//  Created by Adrino Rosario on 18/07/24.
//

import SwiftUI

struct ContentView: View {
    @State private var inputValue: Float = 0.00
    @State private var inputUnit: String = "Celcius"
    @State private var outputUnit: String = "Farenheit"
    
    @FocusState private var inputValueFocused: Bool
    
    let temeperatureUnits = ["Kelvin", "Celcius", "Farenheit"]
    
    
    var temperatureInCelcius: Float {
        switch inputUnit {
        case "Celcius":
            return inputValue
        case "Kelvin":
            return inputValue - 273.15
        case "Farenheit":
            return (inputValue - 30)/2
        default:
            return inputValue
        }
    }
    
    var outputTemperature: Float {
        switch outputUnit {
            case "Celcius":
                return temperatureInCelcius
            case "Kelvin":
                return temperatureInCelcius + 273.15
            case "Farenheit":
            return (temperatureInCelcius * 1.8) + 32
            default:
                return inputValue
        }
    }
    
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Enter the inputs"){
                    TextField("Input Value", value: $inputValue, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($inputValueFocused)
                    
                    Picker("Input Unit", selection: $inputUnit){
                        ForEach(temeperatureUnits, id:\.self){
                            Text($0)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Picker("Output Unit", selection: $outputUnit){
                        ForEach(temeperatureUnits, id:\.self){
                            Text($0)
                        }
                    }
                    .pickerStyle(.menu)

                }
                
                Section("Ouput Temperature") {
                    Text("Temperature in \(outputUnit):     \(outputTemperature.formatted())")
                }
            }
            .navigationTitle("Unito")
            .navigationBarTitleDisplayMode(.automatic)
            .toolbar {
                if inputValueFocused {
                    Button("Done") {
                        inputValueFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
