//
//  ContentView.swift
//  ViewsAndModifiers.  ViewsAndModifiers.  ViewsAndModifiers.  ViewsAndModifiers.  ViewsAndModifiers
//
//  Created by Adrino Rosario on 21/07/24.
//

import SwiftUI

struct Title: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title)
            .foregroundColor(.white)
            .padding()
            .background(.blue)
            .clipShape(.rect(cornerRadius: 120))
    }
}

extension View {
    func titleStyle() -> some View {
        modifier(Title())
    }
}

struct Watermark: ViewModifier {
    var text: String
    func body(content: Content) -> some View {
        ZStack(alignment: .bottomTrailing) {
            content
            
            Text(text)
                .font(.caption)
                .foregroundStyle(.white)
                .padding(5)
                .background(.black)
        }
    }
}

extension View {
    func waterMarked(with text: String) -> some View {
        modifier(Watermark(text: text))
    }
}

struct CustomLargeBlue: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title)
            .foregroundColor(.blue)
            .fontWeight(.bold)
            .fontDesign(.rounded)
    }
}

extension View {
    func largeBlue() -> some View {
        modifier(CustomLargeBlue())
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            Color.yellow
                .frame(width: 300, height: 300)
                .waterMarked(with: "By Adrino")
            Spacer()
            Text("Hello, world!")
        }
        .padding()
        .modifier(CustomLargeBlue())
    }
}

#Preview {
    ContentView()
}
