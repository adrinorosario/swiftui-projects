//
//  ButtonsAnimation.swift
//  Animations
//
//  Created by Adrino Rosario on 31/08/24.
//

import SwiftUI

struct ButtonsAnimation: View {
    
    @State private var animationAmount1 = 1.0
    @State private var animationAmount2 = 0.4
    @State private var animationAmount3 = 0.0
    
    @State private var enabled = false
    
    var body: some View {
        
        
        VStack {
            Spacer()
            Button("Tap me") {
                //animationAmount += 0.5
            }
                .padding(50)
                .background(.yellow)
                .foregroundStyle(.blue)
                .clipShape(.circle)
                //.scaleEffect(animationAmount)
                //.blur(radius: (animationAmount - 1) * 3)
                .overlay(
                Circle()
                    .stroke(.red)
                    .scaleEffect(animationAmount2)
                    .opacity(2 - animationAmount2)
                    .animation(
                        .easeOut(duration: 4)
                            .repeatForever(autoreverses: false),
                        value: animationAmount2
                    )
                )
                .onAppear {
                    animationAmount2 = 5
                }
            
            Spacer()
        }
        
        
        VStack {
            
            Stepper("Scale amount", value: $animationAmount1.animation(
                .easeInOut(duration: 1)
                .repeatCount(3)
            ), in: 1...10)
            
            Spacer()
            
            Button("Tap me") {
                animationAmount1 -= 0.1
            }
            .padding(40)
            .background(.red)
            .foregroundStyle(.white)
            .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
            .scaleEffect(animationAmount1)
            
            Spacer()
        }
        
        VStack {
            Spacer()
            
            Button("Tap me") {
                withAnimation(.spring(duration: 1, bounce: 0.6)) {
                    animationAmount3 += 360
                }
            }
            .padding(40)
            .background(.blue)
            .foregroundStyle(.white)
            .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
            .rotation3DEffect(
                .degrees(animationAmount3),
                axis: (x: 0, y: 1, z: 0)
            )
            
            Spacer()
        }
        
        
        VStack {
            Spacer()
            Button("Tap me") {
                enabled.toggle()
            }
            //the order of modifiers matters here
            .frame(width: 200, height: 200)
            .background(enabled ? .blue : .red)
            .foregroundColor(.white)
            .animation(nil, value: enabled) // this animation modifier controls the 3 modifiers above it
            .clipShape(.rect(cornerRadius: enabled ? 60 : 0))
            .animation(.spring(duration: 1, bounce: 0.9), value: enabled) // this animation modifier controls just the clipShape
            
            
            //the order in which we apply animations matters
            
            Spacer()
        }
    }
}

#Preview {
    ButtonsAnimation()
}
