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
                    .font(.displayL)
                    .foregroundColor(.brandSlateBlack500)

                Text("Your favorite teams and matches")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)

                FSButton(title: "Add Favorites", style: .primary) {
                    // Action
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesTabView()
}
