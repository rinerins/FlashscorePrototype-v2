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
                    .font(FSTypography.headlineLarge)

                Text("Real-time updates coming soon")
                    .font(FSTypography.bodyMedium)
                    .foregroundColor(.fsTextSecondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.fsBackground)
            .navigationTitle("Live")
        }
    }
}

#Preview {
    LiveTabView()
}
