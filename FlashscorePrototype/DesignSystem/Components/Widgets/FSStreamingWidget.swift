//
//  FSStreamingWidget.swift
//  FlashscorePrototype
//
//  Component: Live streaming providers widget for match detail
//  Category: Widget
//  Figma Node ID: 30169:103982 🔑 PRIMARY KEY
//  Figma Component: "Match/Streaming/Widget"
//  SwiftUI Name: FSStreamingWidget ✅ (Correct naming)
//
//  Props:
//  - streamingProviders: [String] - Array of streaming provider names
//  - showGamblingSentence: Bool - Show responsible gambling disclaimer
//  - showBottomPadding: Bool - Add 12px bottom padding/gap
//  - showSeparator: Bool - Show bottom divider line
//
//  Composition:
//  - Uses FSHeadersListSection (node-id 435:23036) for "Live streaming" header
//  - Uses FSStreamBadge (node-id 30169:101076) for each streaming provider
//
//  Notes:
//  - Displays streaming providers in flexible wrap layout with 8px gap
//  - Optional gambling disclaimer text at bottom
//  - Optional bottom separator divider
//

import SwiftUI

/// FlashScore streaming widget component
/// Displays available streaming providers for a match
struct FSStreamingWidget: View {

    // MARK: - Properties

    let streamingProviders: [String]
    let showGamblingSentence: Bool
    let showBottomPadding: Bool
    let showSeparator: Bool

    // MARK: - Constants

    private let horizontalPadding: CGFloat = 16
    private let topPadding: CGFloat = 12
    private let bottomGap: CGFloat = 12
    private let badgeSpacing: CGFloat = 8
    private let disclaimerPadding: CGFloat = 8

    // Gambling disclaimer text
    private let gamblingSentence = "¹) For new customers at bet365. Min deposit requirement. Free Bets are paid as Bet Credits and are available for use upon settlement of bets to value of qualifying deposit. Min odds, bet and payment method exclusions apply. Returns exclude Bet Credits stake. Time limits and T&Cs apply. Registration required. 18+"

    // MARK: - Initialization

    init(
        streamingProviders: [String],
        showGamblingSentence: Bool = true,
        showBottomPadding: Bool = false,
        showSeparator: Bool = false
    ) {
        self.streamingProviders = streamingProviders
        self.showGamblingSentence = showGamblingSentence
        self.showBottomPadding = showBottomPadding
        self.showSeparator = showSeparator
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Header: "Live streaming" with "Advertisement" label
            FSHeadersListSection(
                title: "Live streaming",
                showLiveBadge: false,
                trailingContent: .disclosure
            )

            // Streaming provider badges in flexible wrap layout
            WrappingHStack(providers: streamingProviders, spacing: badgeSpacing)
                .padding(.horizontal, horizontalPadding)
                .padding(.top, topPadding)
                .padding(.bottom, showGamblingSentence ? 0 : topPadding)

            // Bottom padding/gap
            if showBottomPadding {
                Color.white
                    .frame(height: bottomGap)
            }

            // Gambling disclaimer sentence
            if showGamblingSentence {
                Text(gamblingSentence)
                    .font(.overline3Reg)  // 10pt regular
                    .foregroundColor(.greyC500)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, horizontalPadding)
                    .padding(.vertical, disclaimerPadding)
                    .frame(maxWidth: .infinity)
            }

            // Bottom separator
            if showSeparator {
                Divider()
                    .background(Color.greyA500)
            }
        }
        .background(Color.white)
    }
}

// MARK: - WrappingHStack Helper

/// A horizontal stack that wraps its content when it doesn't fit
private struct WrappingHStack: View {
    let providers: [String]
    let spacing: CGFloat

    var body: some View {
        FlowLayout(spacing: spacing) {
            ForEach(providers, id: \.self) { provider in
                FSStreamBadge(title: provider)
            }
        }
    }
}

/// Flow layout that arranges views in rows, wrapping to new rows when needed
private struct FlowLayout: Layout {
    var spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = FlowResult(
            in: proposal.replacingUnspecifiedDimensions().width,
            subviews: subviews,
            spacing: spacing
        )
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = FlowResult(
            in: bounds.width,
            subviews: subviews,
            spacing: spacing
        )
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.positions[index].x, y: bounds.minY + result.positions[index].y), proposal: .unspecified)
        }
    }

    struct FlowResult {
        var size: CGSize = .zero
        var positions: [CGPoint] = []

        init(in maxWidth: CGFloat, subviews: Subviews, spacing: CGFloat) {
            var x: CGFloat = 0
            var y: CGFloat = 0
            var rowHeight: CGFloat = 0

            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)

                if x + size.width > maxWidth, x > 0 {
                    // Move to next row
                    x = 0
                    y += rowHeight + spacing
                    rowHeight = 0
                }

                positions.append(CGPoint(x: x, y: y))
                rowHeight = max(rowHeight, size.height)
                x += size.width + spacing
            }

            self.size = CGSize(width: maxWidth, height: y + rowHeight)
        }
    }
}

// MARK: - Preview

#Preview("Streaming Widget - Default") {
    ScrollView {
        VStack(spacing: 0) {
            FSStreamingWidget(
                streamingProviders: ["ESPN+", "DAZN", "Paramount+", "FuboTV", "Hulu"]
            )

            Color.greyA200.frame(height: 16)

            FSStreamingWidget(
                streamingProviders: ["beIN SPORTS", "Sky Sports"]
            )
        }
    }
    .background(Color(hex: "F5F5F5"))
}

#Preview("Streaming Widget - Variations") {
    ScrollView {
        VStack(spacing: 0) {
            // With separator
            VStack(spacing: 0) {
                Text("With Separator")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding()

                FSStreamingWidget(
                    streamingProviders: ["ESPN+", "DAZN", "Paramount+"],
                    showGamblingSentence: true,
                    showBottomPadding: false,
                    showSeparator: true
                )
            }

            Color.greyA200.frame(height: 16)

            // With bottom padding
            VStack(spacing: 0) {
                Text("With Bottom Padding")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding()

                FSStreamingWidget(
                    streamingProviders: ["Sky Sports", "BT Sport"],
                    showGamblingSentence: true,
                    showBottomPadding: true,
                    showSeparator: false
                )
            }

            Color.greyA200.frame(height: 16)

            // Without gambling sentence
            VStack(spacing: 0) {
                Text("Without Gambling Sentence")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding()

                FSStreamingWidget(
                    streamingProviders: ["ESPN+", "DAZN"],
                    showGamblingSentence: false,
                    showBottomPadding: false,
                    showSeparator: true
                )
            }

            Color.greyA200.frame(height: 16)

            // Many providers
            VStack(spacing: 0) {
                Text("Many Providers (Wrap)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding()

                FSStreamingWidget(
                    streamingProviders: [
                        "ESPN+",
                        "DAZN",
                        "Paramount+",
                        "FuboTV",
                        "Hulu",
                        "beIN SPORTS",
                        "Sky Sports",
                        "BT Sport",
                        "NBC Sports",
                        "CBS Sports"
                    ],
                    showGamblingSentence: true,
                    showBottomPadding: false,
                    showSeparator: true
                )
            }
        }
    }
    .background(Color(hex: "F5F5F5"))
}

#Preview("Streaming Widget - Single Provider") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                streamingProviders: ["ESPN+"],
                showGamblingSentence: true,
                showBottomPadding: false,
                showSeparator: false
            )

            FSStreamingWidget(
                streamingProviders: ["Sky Sports"],
                showGamblingSentence: false,
                showBottomPadding: true,
                showSeparator: true
            )
        }
    }
    .background(Color(hex: "F5F5F5"))
}

#Preview("Streaming Widget - Match Detail Context") {
    ScrollView {
        VStack(spacing: 0) {
            // Match score box (placeholder)
            VStack {
                Text("Match Score Box")
                    .font(.headline)
                Text("Manchester United 2 - 1 Liverpool")
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.white)

            Color.greyA200.frame(height: 16)

            // Streaming widget
            FSStreamingWidget(
                streamingProviders: ["ESPN+", "DAZN", "Paramount+", "FuboTV"],
                showGamblingSentence: true,
                showBottomPadding: false,
                showSeparator: false
            )

            Color.greyA200.frame(height: 16)

            // Match stats (placeholder)
            VStack(alignment: .leading, spacing: 8) {
                Text("Match Statistics")
                    .font(.headline)

                HStack {
                    Text("Possession")
                    Spacer()
                    Text("58% - 42%")
                }
                .font(.subheadline)

                HStack {
                    Text("Shots")
                    Spacer()
                    Text("15 - 12")
                }
                .font(.subheadline)
            }
            .padding()
            .background(Color.white)
        }
    }
    .background(Color(hex: "F5F5F5"))
}

#Preview("Streaming Widget - Real Providers") {
    ScrollView {
        VStack(spacing: 16) {
            Text("Premier League Matches")
                .font(.headline)
                .padding()

            FSStreamingWidget(
                streamingProviders: ["Sky Sports", "BT Sport", "Amazon Prime"],
                showGamblingSentence: false,
                showBottomPadding: false,
                showSeparator: true
            )

            Text("La Liga Matches")
                .font(.headline)
                .padding()

            FSStreamingWidget(
                streamingProviders: ["ESPN+", "beIN SPORTS"],
                showGamblingSentence: false,
                showBottomPadding: false,
                showSeparator: true
            )

            Text("Champions League")
                .font(.headline)
                .padding()

            FSStreamingWidget(
                streamingProviders: ["CBS Sports", "Paramount+", "DAZN"],
                showGamblingSentence: true,
                showBottomPadding: true,
                showSeparator: false
            )
        }
    }
    .background(Color(hex: "F5F5F5"))
}
