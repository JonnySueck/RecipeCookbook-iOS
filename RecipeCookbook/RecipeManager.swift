//
//  RecipeManager.swift
//  RecipeCookbook
//
//  Created by Jonathan Sueck on 2/20/26.
//

import Foundation
internal import Combine

class RecipeManager: ObservableObject {
    @Published var recipes: [Recipe] = []
    
    init() {
        loadRecipes()
    }
    
    func loadRecipes() {
        guard let url = Bundle.main.url(forResource: "recipes", withExtension: "json") else {
            print("❌ Could not find recipes.json")
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            recipes = try decoder.decode([Recipe].self, from: data)
            print("✅ Loaded \(recipes.count) recipes")
        } catch {
            print("❌ Error loading recipes: \(error)")
        }
    }
    
    // FILTERING FUNCTIONS
    
    func recipes(in category: String) -> [Recipe] {
        recipes.filter { $0.category == category }
    }
    
    func recipes(withDifficulty difficulty: String) -> [Recipe] {
        recipes.filter { $0.difficulty == difficulty }
    }
    
    func recipes(matching searchText: String) -> [Recipe] {
        if searchText.isEmpty {
            return recipes
        }
        return recipes.filter { recipe in
            recipe.name.localizedCaseInsensitiveContains(searchText) ||
            recipe.cuisine.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var categories: [String] {
        Array(Set(recipes.map { $0.category })).sorted()
    }
}
