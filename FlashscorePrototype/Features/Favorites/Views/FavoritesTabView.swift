//
//  FavoritesTabView.swift
//  FlashscorePrototype
//
//  Feature: Favorites tab - User preferences over teams, players, favorite matches
//

import SwiftUI

struct FavoritesTabView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: FSSpacing.md) {
                Text("Favorites")
                    .font(FSTypography.headlineLarge)

                Text("Your favorite teams and matches")
                    .font(FSTypography.bodyMedium)
                    .foregroundColor(.fsTextSecondary)

                FSButton(title: "Add Favorites", style: .primary) {
                    // Action
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.fsBackground)
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesTabView()
}
