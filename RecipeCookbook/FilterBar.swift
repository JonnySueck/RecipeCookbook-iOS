//
//  FilterBar.swift
//  RecipeCookbook
//
//  Created by Jonathan Sueck on 2/20/26.
//

import Foundation
import SwiftUI

struct FilterBar: View {
    @Binding var selectedCategory: String?
    @Binding var selectedDifficulty: String?
    let categories: [String]
    
    var body: some View {
        VStack(spacing: 8) {
            // Category Filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(
                        title: "All",
                        isSelected: selectedCategory == nil,
                        action: { selectedCategory = nil }
                    )
                    
                    ForEach(categories, id: \.self) { category in
                        FilterChip(
                            title: category,
                            isSelected: selectedCategory == category,
                            action: { selectedCategory = category }
                        )
                    }
                }
                .padding(.horizontal)
            }
            
            // Difficulty Filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(
                        title: "All Levels",
                        isSelected: selectedDifficulty == nil,
                        action: { selectedDifficulty = nil }
                    )
                    
                    ForEach(["Easy", "Medium", "Hard"], id: \.self) { difficulty in
                        FilterChip(
                            title: difficulty,
                            isSelected: selectedDifficulty == difficulty,
                            action: { selectedDifficulty = difficulty }
                        )
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
    }
}

// Reusable chip to display the filter categories
struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.blue : Color.gray.opacity(0.2))
                .foregroundStyle(isSelected ? .white : .primary)
                .cornerRadius(16)
        }
    }
}
