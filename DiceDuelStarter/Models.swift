//
//  Models.swift
//  DiceDuelStarter
//
//  Created by Justin Wong on 10/24/25.
//

import Foundation

// Here are our models: the first "M" in "M (Model) V (View) VM (View Model)". They describe the data representations within the app. We can create instances of them.

/// `DiceConfiguration` describes the configuration of a dice: the minimum and maximum value. We can randomly sample from the dice configuration with the `rollValue()` method.
struct DiceConfiguration {
    var minValue: Int
    var maxValue: Int
    
    func rollValue() -> Int {
        return Int.random(in: minValue...maxValue)
    }
}

/// `Dice` describes a face up dice. A dice has an associated integer value.
struct Dice: Identifiable {
    let id = UUID()
    var value: Int
}
