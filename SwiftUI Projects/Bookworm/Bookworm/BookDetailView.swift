//
//  BookDetailView.swift
//  Bookworm
//
//  Created by Adrino Rosario on 30/09/24.
//

import SwiftData
import SwiftUI

extension Image {
    static func checkImageExists(named: String) -> Bool {
        return UIImage(named: named) != nil
    }
}

struct BookDetailView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @State private var showingDeleteAlert = false
    
    let book: Book
    var body: some View {
        ScrollView {
            ZStack(alignment: .bottomTrailing) {
                Image(Image.checkImageExists(named: book.genre) ? book.genre : "Default")
                    .resizable()
                    .scaledToFit()
                
                Text(book.genre.uppercased())
                    .fontWeight(.black)
                    .padding()
                    .foregroundStyle(.white)
                    .background(Color.black.opacity(0.75))
                    .clipShape(.rect)
                    .offset(x: -5, y: -5)
            }
            
            Text(book.author)
                .font(.title)
                .foregroundStyle(.secondary)
                .padding()
            
            Text("Date of review: \(book.date.formatted(date: .abbreviated, time: .omitted))")
            
            Text(book.review)
                .padding()
            
            RatingView(rating: .constant(book.rating))
                .font(.largeTitle)
        }
        .navigationTitle(book.title)
        .navigationBarTitleDisplayMode(.inline)
        .scrollBounceBehavior(.basedOnSize)
        .alert("Delete Book", isPresented: $showingDeleteAlert) {
            Button("Delete", role: .destructive, action: deleteBook)
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Are you sure?")
        }
        .toolbar {
            Button("Delete this book", systemImage: "trash") {
                showingDeleteAlert = true
            }
        }
    }
    func deleteBook() {
        modelContext.delete(book)
        dismiss()
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Book.self, configurations: config)
        let example = Book(title: "Titleee", author: "Auuuthor", genre: "Fantasy", review: "Some random review", rating: 4)
        
        return BookDetailView(book: example)
            .modelContainer(container)
    } catch {
        return Text("Error: \(error.localizedDescription)")
    }
}
