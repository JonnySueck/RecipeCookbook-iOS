//
//  ContentView.swift
//  RecipeCookbook
//
//  Created by Jonathan Sueck on 2/20/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var recipeManager = RecipeManager()
    @State private var searchText = ""
    @State private var selectedCategory: String? = nil
    @State private var selectedDifficulty: String? = nil
    
    var filteredRecipes: [Recipe] {
        var result = recipeManager.recipes
        
        // Apply category filter
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        
        // Apply difficulty filter
        if let difficulty = selectedDifficulty {
            result = result.filter { $0.difficulty == difficulty }
        }
        
        // Apply search
        if !searchText.isEmpty {
            result = result.filter { recipe in
                recipe.name.localizedCaseInsensitiveContains(searchText) ||
                recipe.cuisine.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return result
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Filters
                FilterBar(
                    selectedCategory: $selectedCategory,
                    selectedDifficulty: $selectedDifficulty,
                    categories: recipeManager.categories
                )
                
                // Recipe List
                List(filteredRecipes) { recipe in
                    // Enclose in a navigation link to navigate to detail screen upon tap
                    NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
                        RecipeRow(recipe: recipe)
                    }
                }
                .listStyle(.plain)
                .searchable(text: $searchText, prompt: "Search recipes...")
            }
            .navigationTitle("🍳 Cookbook")
        }
    }
}

#Preview {
    ContentView()
}
