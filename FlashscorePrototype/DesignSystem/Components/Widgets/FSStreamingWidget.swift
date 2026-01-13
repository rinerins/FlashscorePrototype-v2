//
//  FSStreamingWidget.swift
//  FlashscorePrototype
//
//  Component: Live Streaming Widget
//  Category: Widget
//  Figma: node-id=30169-103982
//  Figma Component: "Match/Streaming/Widget"
//  Mapping: Match/Streaming/Widget → FSStreamingWidget
//

import SwiftUI

/// Live streaming widget displaying available streaming sources for a match
/// Shows section header with multiple streaming provider badges
struct FSStreamingWidget: View {

    // MARK: - Models

    struct StreamingSource: Identifiable {
        let id = UUID()
        let title: String
        let action: () -> Void

        init(title: String, action: @escaping () -> Void = {}) {
            self.title = title
            self.action = action
        }
    }

    // MARK: - Properties

    let sources: [StreamingSource]
    let showSeparator: Bool
    let showGamblingSentence: Bool
    let showBottomPadding: Bool

    // MARK: - Initialization

    init(
        sources: [StreamingSource],
        showSeparator: Bool = false,
        showGamblingSentence: Bool = true,
        showBottomPadding: Bool = false
    ) {
        self.sources = sources
        self.showSeparator = showSeparator
        self.showGamblingSentence = showGamblingSentence
        self.showBottomPadding = showBottomPadding
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Section Header
            sectionHeader

            // Streaming Sources Row
            streamingSourcesRow

            // Bottom Padding (optional)
            if showBottomPadding {
                Spacer()
                    .frame(height: 12)
                    .background(Color.white)
            }

            // Gambling Sentence (optional)
            if showGamblingSentence {
                gamblingSentence
            }
        }
        .background(Color.white)
        .overlay(
            Group {
                if showSeparator {
                    VStack {
                        Spacer()
                        Rectangle()
                            .fill(Color.greyA300)
                            .frame(height: 1)
                    }
                }
            }
        )
    }

    // MARK: - Section Header

    private var sectionHeader: some View {
        HStack(spacing: 8) {
            // Title
            Text("LIVE STREAMING")
                .font(Font.overline2Bold)
                .foregroundColor(Color.greyC500)
                .textCase(.uppercase)

            Spacer()

            // Advertisement label
            Text("Advertisement")
                .font(Font.overline6Reg)
                .foregroundColor(Color.greyB500)
        }
        .frame(maxWidth: .infinity, maxHeight: 24)
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
        .background(Color.greyA200)
    }

    // MARK: - Streaming Sources Row

    private var streamingSourcesRow: some View {
        // Use LazyVGrid for wrapping layout
        LazyVGrid(
            columns: [GridItem(.adaptive(minimum: 80, maximum: 150), spacing: 8)],
            alignment: .leading,
            spacing: 8
        ) {
            ForEach(sources) { source in
                StreamingBadge(source: source)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .padding(.bottom, 0)
    }

    // MARK: - Gambling Sentence

    private var gamblingSentence: some View {
        Text("¹) For new customers at bet365. Min deposit requirement. Free Bets are paid as Bet Credits and are available for use upon settlement of bets to value of qualifying deposit. Min odds, bet and payment method exclusions apply. Returns exclude Bet Credits stake. Time limits and T&Cs apply. Registration required. 18+")
            .font(Font.overline3Reg)
            .foregroundColor(Color.greyB500)
            .multilineTextAlignment(.center)
            .lineLimit(nil)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.white)
    }
}

// MARK: - Streaming Badge

private struct StreamingBadge: View {
    let source: FSStreamingWidget.StreamingSource

    var body: some View {
        Button {
            source.action()
        } label: {
            HStack(spacing: 4) {
                // Title
                Text(source.title)
                    .font(Font.caption2Reg)
                    .foregroundColor(Color.brandSlateBlack500)

                // External link icon (8x8)
                // Note: Using action-external-link verified from Assets
                FSIconContainer(
                    customIcon: "action-external-link",
                    size: .xxs8,
                    color: Color.greyB500
                )
                .frame(width: 8, height: 8)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .frame(height: 24)
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color.greyA300, lineWidth: 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Preview

#Preview("Streaming Widget - Default") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                sources: [
                    .init(title: "bet365") { print("bet365 tapped") },
                    .init(title: "1xBet") { print("1xBet tapped") },
                    .init(title: "Unibet") { print("Unibet tapped") },
                    .init(title: "Betway") { print("Betway tapped") },
                    .init(title: "William Hill") { print("William Hill tapped") }
                ],
                showSeparator: false,
                showGamblingSentence: true,
                showBottomPadding: false
            )
        }
    }
    .background(Color.greyA200)
}

#Preview("Streaming Widget - No Gambling Sentence") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                sources: [
                    .init(title: "ESPN+") { print("ESPN+ tapped") },
                    .init(title: "DAZN") { print("DAZN tapped") },
                    .init(title: "Sky Sports") { print("Sky Sports tapped") }
                ],
                showSeparator: false,
                showGamblingSentence: false,
                showBottomPadding: false
            )
        }
    }
    .background(Color.greyA200)
}

#Preview("Streaming Widget - With Separator") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                sources: [
                    .init(title: "bet365") { print("bet365 tapped") },
                    .init(title: "1xBet") { print("1xBet tapped") },
                    .init(title: "Unibet") { print("Unibet tapped") }
                ],
                showSeparator: true,
                showGamblingSentence: true,
                showBottomPadding: true
            )
        }
    }
    .background(Color.greyA200)
}

#Preview("Streaming Widget - Many Sources") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                sources: [
                    .init(title: "bet365"),
                    .init(title: "1xBet"),
                    .init(title: "Unibet"),
                    .init(title: "Betway"),
                    .init(title: "William Hill"),
                    .init(title: "Bwin"),
                    .init(title: "Bet-at-home"),
                    .init(title: "888sport")
                ],
                showSeparator: false,
                showGamblingSentence: true,
                showBottomPadding: false
            )
        }
    }
    .background(Color.greyA200)
}
