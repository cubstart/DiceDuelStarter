//
//  DiceDuelStarterApp.swift
//  DiceDuelStarter
//
//  Created by Justin Wong on 10/24/25.
//

import SwiftUI

// This is the entry point into the app.
@main
struct DiceDuelStarterApp: App {
    // Initialize the view model
    @State private var viewModel = GameViewModel()

    var body: some Scene {
        // WindowGroup is how we manage multiple window instances of an app for operating systems that allow for multiple windows like on iPadOS and macOS. But on iOS we can only have one window instance per app.
        WindowGroup {
            StartGameView()
                .environment(viewModel)
                // We can either pass in the view model as an argument into StartGameView or inject it into the view's environment. A subview's environment is inherited from its parent's environment. If you have a very deep view hierarchy, this is great since you don't need to manually pass the view model as an argument through each subview. Because GameViewModel is a class, when we pass it around through the view hierarchy we are simply passing a reference: only one GameViewModel is created and the same one is being passed around to ensure the data state is the same.
        }
    }

}
