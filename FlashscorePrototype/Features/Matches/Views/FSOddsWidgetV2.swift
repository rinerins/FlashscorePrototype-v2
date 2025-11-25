//
//  FSOddsWidgetV2.swift
//  FlashscorePrototype
//
//  Component: Odds widget (Figma-based implementation)
//  Category: Feature Widget
//  Figma: node-id=36205-72058
//

import SwiftUI

/// Odds widget displaying betting markets and bookmaker odds
/// Implementation based directly on Figma design
struct FSOddsWidgetV2: View {

    // MARK: - Bookmaker Odds

    struct BookmakerOdds: Identifiable {
        let id = UUID()
        let bookmaker: FSBookmakerLogo.Bookmaker
        let handicap: String?
        let odds: [OddsValue]
        let showButton: Bool

        struct OddsValue {
            let value: String
            let hasIndicator: Bool
            let indicatorDirection: FSOddsIndicator.Direction?
        }
    }

    // MARK: - Properties

    @State private var selectedMarket = 0
    @State private var isExpanded = false

    let markets: [String]
    let columnHeaders: [String]
    let bookmakerOdds: [BookmakerOdds]
    let visibleCount: Int

    // MARK: - Initialization

    init(
        markets: [String] = ["1X2", "Over/Under", "Asian Handicap", "Both Teams to Score"],
        columnHeaders: [String] = ["Handicap", "1", "X", "2"],
        bookmakerOdds: [BookmakerOdds],
        visibleCount: Int = 3
    ) {
        self.markets = markets
        self.columnHeaders = columnHeaders
        self.bookmakerOdds = bookmakerOdds
        self.visibleCount = visibleCount
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Section header
            FSSectionHeader(
                title: "Odds",
                trailingContent: .disclosure
            )

            // Content container
            VStack(spacing: 0) {
                // Market tabs
                FSSecondaryTabs(
                    titles: markets,
                    selectedIndex: $selectedMarket
                )

                // Table header
                TableHeader(columnHeaders: columnHeaders)

                // Bookmaker rows
                VStack(spacing: 0) {
                    let displayedOdds = isExpanded ? bookmakerOdds : Array(bookmakerOdds.prefix(visibleCount))

                    ForEach(displayedOdds) { odds in
                        BookmakerOddsRow(odds: odds)
                    }
                }
                .padding(.horizontal, 16)

                // Show more button
                if bookmakerOdds.count > visibleCount {
                    Button(action: {
                        withAnimation {
                            isExpanded.toggle()
                        }
                    }) {
                        Text(isExpanded ? "Show less" : "Show more")
                            .font(.bodyMBold)
                            .foregroundColor(.brandSlateBlack500)
                            .padding(.vertical, 8)
                    }
                }

                // Disclaimer
                Text("Gamble Responsibly. Gambling Help Online. 18+")
                    .font(.overline3Reg)
                    .foregroundColor(.greyB500)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
            }
            .background(Color.white)
        }
    }
}

// MARK: - Table Header

struct TableHeader: View {
    let columnHeaders: [String]

    var body: some View {
        HStack(spacing: 4) {
            // Leading space for bookmaker logo
            Text("")
                .frame(width: 75)

            // Handicap column
            Text(columnHeaders[0].uppercased())
                .font(.overline2Bold)
                .foregroundColor(.greyC500)
                .frame(width: 42, alignment: .center)

            // Spacer
            Color.clear
                .frame(width: 4)

            // Remaining columns (1, X, 2)
            ForEach(1..<columnHeaders.count, id: \.self) { index in
                Text(columnHeaders[index].uppercased())
                    .font(.overline2Bold)
                    .foregroundColor(.greyC500)
                    .frame(minWidth: 64, maxWidth: .infinity, maxHeight: .infinity)

                if index < columnHeaders.count - 1 {
                    Color.clear
                        .frame(width: 4)
                }
            }

            // Trailing space
            Color.clear
                .frame(width: 16)
        }
        .frame(height: 24)
        .background(Color.chalkWhite500)
    }
}

// MARK: - Bookmaker Odds Row

struct BookmakerOddsRow: View {
    let odds: FSOddsWidgetV2.BookmakerOdds

    var body: some View {
        VStack(spacing: 4) {
            // Odds row
            HStack(spacing: 4) {
                // Bookmaker logo
                FSBookmakerLogo(bookmaker: odds.bookmaker)

                // Handicap value (if any)
                if let handicap = odds.handicap {
                    Text(handicap)
                        .font(.captionMRegular)
                        .foregroundColor(.brandSlateBlack500)
                        .frame(width: 42, alignment: .center)
                } else {
                    Color.clear
                        .frame(width: 42)
                }

                // Spacer
                Color.clear
                    .frame(width: 4)

                // Odds containers
                ForEach(odds.odds.indices, id: \.self) { index in
                    FSOddsContainer(
                        value: odds.odds[index].value,
                        type: .preMatch,
                        showIndicator: odds.odds[index].hasIndicator,
                        indicatorDirection: odds.odds[index].indicatorDirection
                    )
                    .frame(minWidth: 64, maxWidth: .infinity)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.greyA300, lineWidth: 1)
                    )

                    if index < odds.odds.count - 1 {
                        Color.clear
                            .frame(width: 4)
                    }
                }

                // Trailing space
                Color.clear
                    .frame(width: 16)
            }
            .frame(height: 32)

            // CTA button (if shown)
            if odds.showButton {
                FSBookmakerButton(
                    text: "Place a Bet",
                    bookmaker: odds.bookmaker,
                    fullWidth: true
                ) {
                    print("Opening \(odds.bookmaker.rawValue) betting page")
                }
            }
        }
        .padding(.vertical, 6)
    }
}

// MARK: - Preview

#Preview("Odds Widget V2 - Default") {
    ScrollView {
        FSOddsWidgetV2(
            bookmakerOdds: [
                .init(
                    bookmaker: .tipsport,
                    handicap: "1.44",
                    odds: [
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: true
                ),
                .init(
                    bookmaker: .tipsport,
                    handicap: "1.44",
                    odds: [
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .tipsport,
                    handicap: "1.44",
                    odds: [
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "1.44", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: false
                )
            ]
        )
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Widget V2 - 1X2 Market") {
    ScrollView {
        FSOddsWidgetV2(
            markets: ["1X2", "Over/Under", "Asian Handicap", "Both Teams"],
            columnHeaders: ["", "1", "X", "2"],
            bookmakerOdds: [
                .init(
                    bookmaker: .tipsport,
                    handicap: nil,
                    odds: [
                        .init(value: "2.10", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "3.40", hasIndicator: false, indicatorDirection: nil),
                        .init(value: "2.85", hasIndicator: true, indicatorDirection: .down)
                    ],
                    showButton: true
                ),
                .init(
                    bookmaker: .bet365,
                    handicap: nil,
                    odds: [
                        .init(value: "2.05", hasIndicator: false, indicatorDirection: nil),
                        .init(value: "3.50", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "2.90", hasIndicator: true, indicatorDirection: .down)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .betway,
                    handicap: nil,
                    odds: [
                        .init(value: "2.15", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "3.30", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "2.80", hasIndicator: false, indicatorDirection: nil)
                    ],
                    showButton: false
                )
            ],
            visibleCount: 2
        )
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Widget V2 - Asian Handicap") {
    ScrollView {
        FSOddsWidgetV2(
            markets: ["1X2", "Over/Under", "Asian Handicap", "Both Teams"],
            columnHeaders: ["Handicap", "1", "X", "2"],
            bookmakerOdds: [
                .init(
                    bookmaker: .tipsport,
                    handicap: "+0.5",
                    odds: [
                        .init(value: "1.85", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "2.05", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "1.95", hasIndicator: false, indicatorDirection: nil)
                    ],
                    showButton: true
                ),
                .init(
                    bookmaker: .bet365,
                    handicap: "-0.5",
                    odds: [
                        .init(value: "1.95", hasIndicator: false, indicatorDirection: nil),
                        .init(value: "1.95", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "1.90", hasIndicator: true, indicatorDirection: .down)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .betway,
                    handicap: "+1.5",
                    odds: [
                        .init(value: "1.50", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "2.50", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "2.00", hasIndicator: false, indicatorDirection: nil)
                    ],
                    showButton: false
                )
            ]
        )
    }
    .background(Color(.systemGroupedBackground))
}
