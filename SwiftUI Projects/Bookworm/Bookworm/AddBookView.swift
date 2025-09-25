//
//  AddBookView.swift
//  Bookworm
//
//  Created by Adrino Rosario on 27/09/24.
//

import SwiftUI

struct AddBookView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State private var title = ""
    @State private var author = ""
    @State private var genre = "Fantasy"
    @State private var rating = 0
    @State private var review = ""
    
    @State private var showingAlert = false
    
    let bookGenres = [
        "Fantasy", "Science Fiction", "Dystopian", "Adventure", "Romance",
        "Detective", "Mystery", "Thriller", "Horror", "Historical Fiction",
        "Young Adult", "Children’s", "Memoir", "Biography", "Self-help",
        "Health", "Guide", "Travel", "True Crime", "Humor", "Paranormal",
        "Art", "Cookbooks", "Diaries", "Journals", "Prayer books",
        "Spirituality", "Religion", "Science", "History", "Math",
        "Poetry", "Encyclopedias", "Dictionaries", "Comics", "Graphic Novels",
        "Drama", "Anthologies", "Classic", "Short Stories", "Essays"
    ]

    
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name of the book", text: $title)
                    TextField("Author's Name", text: $author)
                    
                    Picker("Genre", selection: $genre) {
                        ForEach(bookGenres, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
                
                Section("Write a review") {
                    TextEditor(text: $review)
                        .frame(height: 150)
                    RatingView(rating: $rating)
                }
                
                
                Section {
                    Button("Save") {
                        let newBook = Book(title: title, author: author, genre: genre, review: review, rating: rating)
                        modelContext.insert(newBook)
                        dismiss()
                    }
                }
                .disabled(!checkBookDetails())
            }
            .navigationTitle("Add Book")
            .alert("Invalid Details", isPresented: $showingAlert) {
                Button("Okay") { }
            }
        }
    }
    
    func checkBookDetails() -> Bool {
        if title.count == 0 || author.count == 0 || genre.count == 0 {
            return false
        }
        return true
    }
}

#Preview {
    AddBookView()
}
