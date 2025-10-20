//
//  HPTriviaApp.swift
//  HPTrivia
//
//  Created by nitin chandrakar on 19/10/25.
//

import SwiftUI

@main
struct HPTriviaApp: App {
    private var game = Game()
    
    
    var body: some Scene {
        WindowGroup {
            ContentView().environment(game)
        }
    }
}

/**
 App development plan
 - Game intro screen
 - Gameplay screen
 - Game logic
 - Celebration
 - Audio
 - Animation
 - In-app purchase
 - Store
 - Instruction screen
 - Books
 - Persist scores
 */
