//
//  MatchesTabView.swift
//  FlashscorePrototype
//
//  Feature: Matches tab - Live scores, match lists, match details
//

import SwiftUI

struct MatchesTabView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: FSSpacing.md) {
                Text("Matches")
                    .font(FSTypography.headlineLarge)

                FSBadge(text: "Coming Soon", variant: .scheduled)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.fsBackground)
            .navigationTitle("Matches")
        }
    }
}

#Preview {
    MatchesTabView()
}
