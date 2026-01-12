//
//  LiveTabView.swift
//  FlashscorePrototype
//
//  Feature: Live tab - All live matches today
//

import SwiftUI

struct LiveTabView: View {
    @State private var selectedSport = "Football"
    @State private var showSportPicker = false

    var body: some View {
        NavigationStack {
            VStack(spacing: FSSpacing.md32) {
                FSBadge(text: "LIVE", variant: .live)

                Text("Live Matches")
                    .font(.displayL)
                    .foregroundColor(.brandSlateBlack500)

                Text("Real-time updates coming soon")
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
    LiveTabView()
}
