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
                ScrollView {
                    VStack(spacing: 0){}
                }
                .background(Color.greyA200)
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
                            Image(FSIconName.gift)
                                .resizable()
                                .frame(width: 20, height: 20)
                                .overlay(
                                    Circle()
                                        .fill(Color.brandRed500)
                                        .frame(width: 8, height: 8)
                                        .offset(x: 6, y: -6)
                                )
                        }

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
