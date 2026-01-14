//
//  FavoritesTabView.swift
//  FlashscorePrototype
//
//  Feature: Favorites tab - User preferences over teams, players, favorite matches
//

import SwiftUI

struct FavoritesTabView: View {
    @State private var selectedSport = "Football"
    @State private var showSportPicker = false

    var body: some View {
        NavigationStack {
            VStack(spacing: FSSpacing.md32) {
                Text("Favorite matches")
                    .font(.displayL)
                    .foregroundColor(.brandSlateBlack500)

                Text("Favorite matches coming soon")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)

            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { showSportPicker = true }) {
                        HStack(spacing: 8) {
                            Image("flashscore-symbol-positive")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 24)
                            Text("Favorites")
                                .font(.headingL)
                        }
                    }
                }

                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(FSIconName.search)
                            .resizable()
                            .frame(width: 20, height: 20)
                    }

                    Button(action: {}) {
                        Image(FSIconName.profile)
                            .resizable()
                            .frame(width: 20, height: 20)
                    }

                    Button(action: {}) {
                        Image(FSIconName.menu)
                            .resizable()
                            .frame(width: 20, height: 20)
                    }
                }
            }
            .sheet(isPresented: $showSportPicker) {
                SportPickerView(selectedSport: $selectedSport)
            }
        }
    }
}

#Preview {
    FavoritesTabView()
}
