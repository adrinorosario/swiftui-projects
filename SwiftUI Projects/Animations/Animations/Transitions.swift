//
//  Transitions.swift
//  Animations
//
//  Created by Adrino Rosario on 31/08/24.
//

import SwiftUI


struct CornerRotateModifier: ViewModifier {
    let amount: Double
    let anchor: UnitPoint
    
    func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(amount), anchor: anchor)
            .clipped()
    }
}

extension AnyTransition {
    static var pivot: AnyTransition {
        .modifier(
            active: CornerRotateModifier(amount: -90, anchor: .topLeading),
            identity: CornerRotateModifier(amount: 0, anchor: .topLeading)
        )
    }
}

struct Transitions: View {
    let letters = Array("Adrino Rosario James")
    
    @State private var dragAmount = CGSize.zero
    @State private var isShowing = false
    @State private var dragAmt = CGSize.zero
    @State private var isEnabled = false
    @State private var isPivoting = false
    
    var body: some View {
        VStack {
            HStack(spacing: 0) {
                ForEach(0..<letters.count, id: \.self) { num in
                    Text(String(letters[num]))
                        .padding(2)
                        .font(.title)
                        .background(isEnabled ? .blue : .red)
                        .offset(dragAmt)
                        .animation(.linear.delay(Double(num) / 20), value: dragAmt)
                }
            }
            .gesture(
                DragGesture()
                    .onChanged { dragAmt = $0.translation }
                    .onEnded { _ in
                        dragAmt = .zero
                        isEnabled.toggle()
                    }
            )
            
            
            VStack {
                Spacer()
                
                Button("Tap me") {
                    withAnimation {
                        isShowing.toggle()
                    }
                }
                if(isShowing) {
                    LinearGradient(colors: [.yellow, .red], startPoint: .topTrailing, endPoint: .bottomLeading)
                        .frame(width: 300, height: 200)
                        .clipShape(.rect(cornerRadius: 30))
                        .offset(dragAmount)
                        .gesture(
                            DragGesture()
                                .onChanged { dragAmount = $0.translation }
                                .onEnded { _ in
                                    withAnimation(.bouncy) {
                                        dragAmount = .zero
                                        isShowing.toggle()
                                    }
                                }
                        )
                        .transition(.asymmetric(insertion: .scale, removal: .opacity))
                        //.transition(.pivot)
                }
                //.animation(.bouncy, value: dragAmount)
                
                Spacer()
                Spacer()
            }
            
            ZStack {
                Button("Tap me") {
                    withAnimation {
                        isShowing.toggle()
                    }
                }
                if(isShowing) {
                    LinearGradient(colors: [.yellow, .red], startPoint: .topTrailing, endPoint: .bottomLeading)
                        .frame(width: 300, height: 200)
                        .clipShape(.rect(cornerRadius: 30))
                        .offset(dragAmount)
                        .gesture(
                            DragGesture()
                                .onChanged { dragAmount = $0.translation }
                                .onEnded { _ in
                                    withAnimation(.bouncy) {
                                        dragAmount = .zero
                                        isShowing.toggle()
                                    }
                                }
                        )
                        .transition(.pivot)
                }
            }
            .onTapGesture {
                withAnimation {
                    isShowing.toggle()
                }
            }
            
            Spacer()
            Spacer()
            
        }
    }
}

#Preview {
    Transitions()
}
