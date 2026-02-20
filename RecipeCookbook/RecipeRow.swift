//
//  RecipeRow.swift
//  RecipeCookbook
//
//  Created by Jonathan Sueck on 2/20/26.
//

import SwiftUI

struct RecipeRow: View {
    let recipe: Recipe
    
    var body: some View {
        HStack(spacing: 12) {
            // Category Icon
            Text(recipe.categoryIcon)
                .font(.system(size: 40))
            
            // Recipe Info
            VStack(alignment: .leading, spacing: 4) {
                Text(recipe.name)
                    .font(.headline)
                
                HStack(spacing: 8) {
                    // Time
                    Label(recipe.timeDisplay, systemImage: "clock")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    
                    // Difficulty
                    Text(recipe.difficultyIcon)
                        .font(.caption)
                    
                    // Servings
                    Label("\(recipe.servings)", systemImage: "person.2")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                // Cuisine
                Text(recipe.cuisine)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Color.blue.opacity(0.1))
                    .foregroundStyle(.blue)
                    .cornerRadius(4)
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    RecipeRow(recipe: Recipe(
        id: "1",
        name: "Pancakes",
        category: "Breakfast",
        difficulty: "Easy",
        prepTime: 10,
        cookTime: 15,
        servings: 4,
        ingredients: [],
        instructions: "",
        cuisine: "American"
    ))
}
