//
//  StandingsTabView.swift
//  FlashscorePrototype
//
//  Feature: Standings tab - League tables and rankings
//

import SwiftUI

struct StandingsTabView: View {
    @State private var selectedSport = "Football"
    @State private var showSportPicker = false

    var body: some View {
        NavigationStack {
            VStack(spacing: FSSpacing.md32) {
                Text("Standings")
                    .font(.displayL)
                    .foregroundColor(.brandSlateBlack500)

                Text("League tables and rankings")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)

                FSButton(title: "View Premier League", style: .secondary) {
                    // Action
                }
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
                            Text(selectedSport)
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
    StandingsTabView()
}
