//
//  Recipe.swift
//  RecipeCookbook
//
//  Created by Jonathan Sueck on 2/20/26.
//

import Foundation

struct Recipe: Codable, Identifiable {
    let id: String
    let name: String
    let category: String
    let difficulty: String
    let prepTime: Int
    let cookTime: Int
    let servings: Int
    let ingredients: [String]
    let instructions: String
    let cuisine: String
    
    // COMPUTED PROPERTIES
    
    var totalTime: Int {
        prepTime + cookTime
    }
    
    var difficultyIcon: String {
        switch difficulty {
        case "Easy": return "⭐"
        case "Medium": return "⭐⭐"
        case "Hard": return "⭐⭐⭐"
        default: return "⭐"
        }
    }
    
    var categoryIcon: String {
        switch category {
        case "Breakfast": return "🍳"
        case "Lunch": return "🥗"
        case "Dinner": return "🍽️"
        case "Dessert": return "🍰"
        default: return "🍴"
        }
    }
    
    var timeDisplay: String {
        if totalTime < 60 {
            return "\(totalTime) min"
        } else {
            let hours = totalTime / 60
            let minutes = totalTime % 60
            return minutes > 0 ? "\(hours)h \(minutes)m" : "\(hours)h"
        }
    }
}
