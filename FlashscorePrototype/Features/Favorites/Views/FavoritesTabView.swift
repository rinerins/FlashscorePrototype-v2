//
//  FavoritesTabView.swift
//  FlashscorePrototype
//
//  Feature: Favorites tab - User preferences over teams, players, favorite matches
//

import SwiftUI

struct FavoritesTabView: View {
    @State private var selectedCategory: FavoriteCategory = .teams
    @State private var selectedSport = "Football"
    @State private var showSportPicker = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: FSSpacing.xs16) {

                    // Category tabs
                    FSCategoryTabs(
                        categories: FavoriteCategory.allCases,
                        selectedCategory: $selectedCategory
                    )

                    // Content based on selected category
                    if selectedCategory == .teams {
                        VStack(spacing: 1) {
                            ForEach(MockFavoritesData.favoriteTeams) { team in
                                FSFavoriteTeamCard(
                                    teamName: team.name,
                                    logoName: team.logoName,
                                    league: team.league,
                                    onTap: {}
                                )

                                if team.id != MockFavoritesData.favoriteTeams.last?.id {
                                    Divider()
                                        .padding(.horizontal, FSSpacing.xs16)
                                }
                            }
                        }
                        .background(Color.white)
                        .cornerRadius(8)
                        .padding(.horizontal, FSSpacing.xs16)
                    } else {
                        // Matches category - empty state
                        VStack(spacing: FSSpacing.xs16) {
                            Text("No favorite matches yet")
                                .font(.bodyMRegular)
                                .foregroundColor(.greyC500)
                                .padding(.top, FSSpacing.xs16)
                        }
                        .frame(maxWidth: .infinity)
                    }

                    // Bottom spacing
                    Color.clear.frame(height: FSSpacing.xl)
                }
                .padding(.top, FSSpacing.xxs8)
            }
            .background(Color.white)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    HStack(spacing: 8) {
                        Image("flashscore-symbol-positive")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 24)
                        Text("Favorites")
                            .font(.headingL)
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(FSIconName.add)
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
