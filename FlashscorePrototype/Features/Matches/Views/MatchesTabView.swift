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
                    .font(.displayL)
                    .foregroundColor(.brandSlateBlack500)

                FSBadge(text: "Coming Soon", variant: .scheduled)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
            .navigationTitle("Matches")
        }
    }
}

#Preview {
    MatchesTabView()
}
