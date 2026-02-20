//
//  RecipeDetailView.swift
//  RecipeCookbook
//
//  Created by Jonathan Sueck on 2/20/26.
//

import Foundation
import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text(recipe.categoryIcon)
                        .font(.system(size: 60))
                    
                    Text(recipe.name)
                        .font(.largeTitle)
                        .bold()
                    
                    HStack { // Recipe description chips
                        Text(recipe.cuisine)
                            .font(.subheadline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 4)
                            .background(Color.blue.opacity(0.2))
                            .foregroundStyle(.blue)
                            .cornerRadius(8)
                        
                        Text(recipe.difficulty)
                            .font(.subheadline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 4)
                            .background(difficultyColor.opacity(0.2))
                            .foregroundStyle(difficultyColor)
                            .cornerRadius(8)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                
                // Quick Info tiles under header
                HStack(spacing: 20) {
                    InfoBox(icon: "clock", title: "Total", value: recipe.timeDisplay)
                    InfoBox(icon: "timer", title: "Prep", value: "\(recipe.prepTime)m")
                    InfoBox(icon: "flame", title: "Cook", value: "\(recipe.cookTime)m")
                    InfoBox(icon: "person.2", title: "Serves", value: "\(recipe.servings)")
                }
                
                Divider()
                
                // Ingredients section
                VStack(alignment: .leading, spacing: 12) {
                    Text("Ingredients")
                        .font(.title2)
                        .bold()
                    
                    ForEach(recipe.ingredients, id: \.self) { ingredient in
                        HStack(alignment: .top, spacing: 8) {
                            Text("•")
                                .foregroundStyle(.blue)
                            Text(ingredient)
                        }
                    }
                }
                
                Divider()
                
                // Instructions section
                VStack(alignment: .leading, spacing: 12) {
                    Text("Instructions")
                        .font(.title2)
                        .bold()
                    
                    Text(recipe.instructions)
                        .lineSpacing(6)
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    var difficultyColor: Color {
        switch recipe.difficulty {
        case "Easy": return .green
        case "Medium": return .orange
        case "Hard": return .red
        default: return .gray
        }
    }
}

struct InfoBox: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.blue)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.subheadline)
                .bold()
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(Color(.secondarySystemBackground))
        .cornerRadius(8)
    }
}

#Preview {
    NavigationStack {
        RecipeDetailView(recipe: Recipe(
            id: "1",
            name: "Pancakes",
            category: "Breakfast",
            difficulty: "Easy",
            prepTime: 10,
            cookTime: 15,
            servings: 4,
            ingredients: [
                "2 cups flour",
                "2 eggs",
                "1 3/4 cups milk"
            ],
            instructions: "Mix ingredients and cook on griddle.",
            cuisine: "American"
        ))
    }
}
