//
//  LiveTabView.swift
//  FlashscorePrototype
//
//  Feature: Live tab - All live matches today
//

import SwiftUI

struct LiveTabView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: FSSpacing.md) {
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
            .navigationTitle("Live")
        }
    }
}

#Preview {
    LiveTabView()
}
