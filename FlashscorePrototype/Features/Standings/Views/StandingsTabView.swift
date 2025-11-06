//
//  StandingsTabView.swift
//  FlashscorePrototype
//
//  Feature: Standings tab - League tables and rankings
//

import SwiftUI

struct StandingsTabView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: FSSpacing.md) {
                Text("Standings")
                    .font(FSTypography.headlineLarge)

                Text("League tables and rankings")
                    .font(FSTypography.bodyMedium)
                    .foregroundColor(.fsTextSecondary)

                FSButton(title: "View Premier League", style: .secondary) {
                    // Action
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.fsBackground)
            .navigationTitle("Standings")
        }
    }
}

#Preview {
    StandingsTabView()
}
