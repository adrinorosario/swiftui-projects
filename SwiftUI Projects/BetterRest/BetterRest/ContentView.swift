//
//  ContentView.swift
//  BetterRest
//
//  Created by Adrino Rosario on 24/07/24.
//

import CoreML
import SwiftUI

struct ContentView: View {
    
    @State private var wakeUp = defaultWakeTime
    @State private var sleepAmount = 8.0
    @State private var coffeeAmount = 1
    
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showingAlert = false
    
    @State private var finalSleepTime = ""
    
    static var defaultWakeTime: Date {
        var components = DateComponents()
        components.hour = 7
        components.minute = 0
        return Calendar.current.date(from: components) ?? .now
    }
    
    var body: some View {
        NavigationStack {
            Form {
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("When do you want to wake up?")
                        .font(.headline)
                    DatePicker("Please enter a time", selection: $wakeUp, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                }
                
//                Section("When do you want to wake up?") {
////                    Text("When do you want to wake up?")
////                        .font(.headline)
//                    DatePicker("Please enter a time", selection: $wakeUp, displayedComponents: .hourAndMinute)
//                        .labelsHidden()
//                }
//                .headerProminence(.increased)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text("How much hours of sleep do you want to get?")
                        .font(.headline)
                    Stepper("\(sleepAmount.formatted()) hours", value: $sleepAmount, in: 4...12, step: 0.25)
                }
                
//                Section("How much hours of sleep do you want to get?") {
////                    Text("How much hours of sleep do you want to get?")
////                        .font(.headline)
//                    Stepper("\(sleepAmount.formatted()) hours", value: $sleepAmount, in: 4...12, step: 0.25)
//                }
//                .headerProminence(.increased)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text("Daily coffee intake")
                        .font(.headline)
                    Stepper("^[\(coffeeAmount) cup](inflect: true)", value: $coffeeAmount, in: 1...20)
                    
//                    Picker("^[\(coffeeAmount+1) cup](inflect: true)", selection: $coffeeAmount) {
//                        ForEach(1..<21){ cups in
//                            Text("^[\(cups) cup](inflect: true)")
//                        }
//                    }
//                    .pickerStyle(.menu)

                }
                
                Button("Calculate sleep time", action: calculateBedtime)
                
//                Section("Daily coffee intake") {
////                    Text("Daily coffee intake")
////                        .font(.headline)
//                    Steppei r("^[\(coffeeAmount) cup](inflect: true)", value: $coffeeAmount, in: 1...20)
//                }
//                .headerProminence(.increased)
                
                
                Section {
                    Text("Your ideal sleep time is: \(Text(finalSleepTime).font(.system(size: 20)))")
                        .fontWeight(.medium)
                }
                
            }
//            .toolbar {
//                Button("Calculate", action: calculateBedtime)
//            }
            .navigationTitle("BetterRest")
//            .alert(alertTitle, isPresented: $showingAlert) {
//                Button("OK") { }
//            } message: {
//                Text(alertMessage)
//            }
        }
    }
    
    func calculateBedtime() {
        do {
            let config = MLModelConfiguration()
            let model = try BetterRest(configuration: config) // this instance reads in all the data and outputs predictions
            
            let components = Calendar.current.dateComponents([.hour, .minute], from: wakeUp)
            let hour = (components.hour ?? 0) * 60 * 60
            let minute = (components.minute ?? 0) * 60
            
            let prediction = try model.prediction(wake: Double(hour + minute), estimatedSleep: Double(sleepAmount), coffee: Double(coffeeAmount))
            
            let sleepTime = wakeUp - prediction.actualSleep // time they should go to bed
            
            finalSleepTime = sleepTime.formatted(date: .omitted, time: .shortened)
            
            alertTitle = "Your ideal bedtime is"
            alertMessage = sleepTime.formatted(date: .omitted, time: .shortened)
            
        } catch {
            // some errors caught
            alertTitle = "Error"
            alertMessage = "Sorry, there was a problem calculating your bedtime"
        }
        showingAlert = true
    }
}

#Preview {
    ContentView()
}
