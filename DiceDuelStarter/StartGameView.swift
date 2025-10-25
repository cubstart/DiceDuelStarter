//
//  StartGameView.swift
//  DiceDuelStarter
//
//  Created by Justin Wong on 10/24/25.
//

import SwiftUI

struct StartGameView: View {
    // We get the GameViewModel instance that was injected into StartGameView's environment
    @Environment(GameViewModel.self) var viewModel
    
    var body: some View {
        // A NavigationStack is how we can implement navigation. Like the name suggests, it uses a stack data structure to manage views. Using a NavigationStack provides automatic UI behavior like the back button to go back to the previous view.
        NavigationStack {
            Text("Implement StartGameView")
        }
    }
}

// We can create our own views and use them in other views! This concept is called view composition where we compose larger views from more smaller views. A good practice is to keep your views lean and refactor shared view code into their own views so you can reuse them in multiple places throughout the app.
struct CustomizeDiceTextField: View {
    var body: some View {
        Text("Implement CustomizeDiceTextField")
    }
}

// Every SwiftUI template file has this #Preview macro by default. The code inside the preview is only used to drive the SwiftUI canvas. The SwiftUI canvas can be triggered by the shortcut OPTION-COMMAND-ENTER and is used to help speed up development of your UI since it updates live as you code.
#Preview {
    StartGameView()
        .environment(GameViewModel())
        // Our StartGameView view expects a GameViewModel in its environment so in our Preview, we have to inject an instance of GameViewModel into StartGameView's environment.
}
