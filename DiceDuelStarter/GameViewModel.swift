//
//  GameViewModel.swift
//  DiceDuelStarter
//
//  Created by Justin Wong on 10/24/25.
//

import Foundation
import Observation

// GameViewModel is our view model in our MVVM architecture. View Models serve as "managers" in our app.
@Observable
class GameViewModel {
    
    // MARK: - View Model Properties
    // If you have properties in an observable view model and views that depend on them, whenever those properties change, the views will rerender to reflect the updated values.
    var playerOneScore = 0
    var playerTwoScore = 0
    
    var playerOneDices: [Dice] = []
    var playerTwoDices: [Dice] = []
    
    // Properties marked with @ObservationIgnored will not be observed
    @ObservationIgnored
    // `diceConfiguration` is an Optional value. Optionals in Swift allow us to set `nil` (absence of a value) to variables. It either has a value or it doesn't. In order to get access to the wrapped value, we have to "unwrap" it.
    var diceConfiguration: DiceConfiguration?
    @ObservationIgnored
    var numOfDices = 1
    
    
    // MARK: - View Model Methods
    
    // These methods here are called by our SwiftUI views. They provide an interface between the view model's properties and our views.
    func startGame(numOfDices: Int, numOfDiceSides: Int) {
        self.numOfDices = numOfDices
        diceConfiguration = DiceConfiguration(minValue: 1, maxValue: numOfDiceSides)
    }
    
    func rollDice() {
        guard let diceConfiguration else {
            return
        }
        
        playerOneDices.removeAll()
        playerTwoDices.removeAll()
        
        (0..<numOfDices).forEach { _ in
            playerOneDices.append(Dice(value: diceConfiguration.rollValue()))
            playerTwoDices.append(Dice(value: diceConfiguration.rollValue()))
        }
        
        playerOneScore += playerOneDices.map{ $0.value }.reduce(0, +)
        playerTwoScore += playerTwoDices.map{ $0.value }.reduce(0, +)
    }
    
    func resetGame() {
        playerOneScore = 0
        playerTwoScore = 0
        
        playerOneDices.removeAll()
        playerTwoDices.removeAll()
        
        diceConfiguration = nil
        numOfDices = 1
    }
}
