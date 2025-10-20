//
//  SelectBooks.swift
//  HPTrivia
//
//  Created by nitin chandrakar on 19/10/25.
//

import SwiftUI

struct SelectBooks: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(Game.self) private var game
    
    @State private var showError = false
    @State private var errorMessage = ""
    
    private var store = Store()
    
    private var activeBooks: Bool{
        for book in game.bookQuestions.books {
            if book.status == .active {
                return true
            }
        }
        
        return false
    }
    
    var body: some View {
        ZStack{
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack{
                Text("Which books would you like to see questions from?")
                    .font(.title)
                    .multilineTextAlignment(.center)
                    .padding()
                
                
                ScrollView{
                    LazyVGrid(columns: [GridItem(), GridItem()]){
                        ForEach(game.bookQuestions.books){ book in
                            if book.status == .active || (book.status == .locked && store.purchased.contains(book.image)){
                                ActiveBook(book: book)
                                    .task {
                                        game.bookQuestions.changeStatus(of: book.id, to: .active)
                                    }
                                .onTapGesture {
                                    game.bookQuestions.changeStatus(of: book.id, to: .inactive)
                                }
                                
                            } else if book.status == .inactive{
                                InActiveBook(book: book)
                                .onTapGesture {
                                    game.bookQuestions.changeStatus(of: book.id, to: .active)
                                }
                            } else {
                                
                                LockedBook(book: book)
                                .onTapGesture {
                                    guard book.id >= 4 else { return }
                                    let productIndex = book.id - 4
                                    guard productIndex < store.products.count else { return }
                                    
                                    Task {
                                        do {
                                            try await store.purchase(store.products[productIndex])
                                        } catch {
                                            await MainActor.run {
                                                errorMessage = error.localizedDescription
                                                showError = true
                                            }
                                        }
                                    }
                                }
                                
                            }
                        }
                    }
                }
                
                if !activeBooks{
                    Text("You must select at least 1 book")
                        .multilineTextAlignment(.center)
                }
                
                Button("Done"){
                    game.bookQuestions.saveStatus()
                    
                    dismiss()
                }
                .font(.largeTitle)
                .padding()
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by:0.2))
                .foregroundStyle(.white)
                .disabled(!activeBooks)
            }
            .foregroundStyle(.black)
        }
        .alert("Purchase Error", 
               isPresented: $showError,
               actions: { Button("OK") { } },
               message: { Text(errorMessage) })
        .task {
            do {
                try await store.loadProducts()
            } catch {
                errorMessage = "Failed to load products"
                showError = true
            }
        }
    }
}

#Preview {
    SelectBooks()
        .environment(Game())
}
