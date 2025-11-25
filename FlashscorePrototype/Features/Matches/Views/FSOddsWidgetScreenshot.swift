//
//  FSOddsWidget.swift
//  FlashscorePrototype
//
//  Component: Odds widget for match detail screens
//  Category: Feature Widget
//

import SwiftUI

/// Odds widget displaying betting markets and bookmaker odds
struct FSOddsWidgetScreenshot: View {

    // MARK: - Bookmaker Odds

    struct BookmakerOdds: Identifiable {
        let id = UUID()
        let bookmaker: FSBookmakerLogo.Bookmaker
        let staticOdds: String?
        let odds: [OddsValue]

        struct OddsValue {
            let value: String
            let indicator: FSOddsIndicator.Direction?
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

            VStack(spacing: 16) {
                // Market tabs
                FSSecondaryTabs(
                    titles: markets,
                    selectedIndex: $selectedMarket
                )

                // Column headers
                HStack(spacing: 8) {
                    Text(columnHeaders[0])
                        .font(.captionMBold)
                        .foregroundColor(.greyC500)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    ForEach(1..<columnHeaders.count, id: \.self) { index in
                        Text(columnHeaders[index])
                            .font(.captionMBold)
                            .foregroundColor(.greyC500)
                            .frame(width: 64)
                    }
                }
                .padding(.horizontal, 16)

                // Bookmaker rows
                VStack(spacing: 12) {
                    let displayedOdds = isExpanded ? bookmakerOdds : Array(bookmakerOdds.prefix(visibleCount))

                    ForEach(displayedOdds) { odds in
                        BookmakerRow(odds: odds)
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
                    .font(.caption2)
                    .foregroundColor(.greyB500)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
            }
            .padding(.vertical, 16)
            .background(Color.white)
        }
    }
}

// MARK: - Bookmaker Row

struct BookmakerRow: View {
    let odds: FSOddsWidgetScreenshot.BookmakerOdds

    var body: some View {
        VStack(spacing: 12) {
            // Odds row
            HStack(spacing: 8) {
                // Bookmaker logo
                FSBookmakerLogo(bookmaker: odds.bookmaker)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // Static odds (if any)
                if let staticOdds = odds.staticOdds {
                    Text(staticOdds)
                        .font(.captionMBold)
                        .foregroundColor(.brandSlateBlack500)
                }

                // Odds containers
                ForEach(odds.odds.indices, id: \.self) { index in
                    FSOddsContainer(
                        value: odds.odds[index].value,
                        type: .preMatch,
                        showIndicator: odds.odds[index].indicator != nil,
                        indicatorDirection: odds.odds[index].indicator
                    )
                }
            }

            // CTA button
            FSBookmakerButton(
                text: "Place a Bet",
                bookmaker: odds.bookmaker
            ) {
                print("Opening \(odds.bookmaker.rawValue) betting page")
            }
        }
    }
}

// MARK: - Preview

#Preview("Odds Widget - Default") {
    ScrollView {
        FSOddsWidgetScreenshot(
            bookmakerOdds: [
                .init(
                    bookmaker: .tipsport,
                    staticOdds: "1.44",
                    odds: [
                        .init(value: "1.44", indicator: .up),
                        .init(value: "1.44", indicator: .up),
                        .init(value: "1.44", indicator: .up)
                    ]
                ),
                .init(
                    bookmaker: .bet365,
                    staticOdds: "1.44",
                    odds: [
                        .init(value: "1.44", indicator: .up),
                        .init(value: "1.44", indicator: nil),
                        .init(value: "1.44", indicator: .down)
                    ]
                ),
                .init(
                    bookmaker: .betway,
                    staticOdds: "1.44",
                    odds: [
                        .init(value: "1.44", indicator: nil),
                        .init(value: "1.44", indicator: .up),
                        .init(value: "1.44", indicator: .up)
                    ]
                ),
                .init(
                    bookmaker: .unibet,
                    staticOdds: "1.50",
                    odds: [
                        .init(value: "1.50", indicator: .down),
                        .init(value: "1.50", indicator: .up),
                        .init(value: "1.50", indicator: nil)
                    ]
                ),
                .init(
                    bookmaker: .bwin,
                    staticOdds: "1.48",
                    odds: [
                        .init(value: "1.48", indicator: .up),
                        .init(value: "1.48", indicator: .down),
                        .init(value: "1.48", indicator: .up)
                    ]
                )
            ]
        )
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Widget - Match 1X2") {
    ScrollView {
        VStack(spacing: 16) {
            // Match info
            VStack(spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Manchester United")
                        Text("Liverpool")
                    }
                    .font(.headline)

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        Text("2")
                        Text("2")
                    }
                    .font(.title2)
                    .fontWeight(.bold)

                    Text("68'")
                        .font(.headline)
                        .foregroundColor(.brandRed500)
                        .padding(.leading, 8)
                }
            }
            .padding()
            .background(Color.white)

            // Odds widget
            FSOddsWidgetScreenshot(
                markets: ["1X2", "Over/Under", "Asian Handicap", "Both Teams"],
                columnHeaders: ["", "1", "X", "2"],
                bookmakerOdds: [
                    .init(
                        bookmaker: .tipsport,
                        staticOdds: nil,
                        odds: [
                            .init(value: "2.10", indicator: .up),
                            .init(value: "3.40", indicator: nil),
                            .init(value: "2.85", indicator: .down)
                        ]
                    ),
                    .init(
                        bookmaker: .bet365,
                        staticOdds: nil,
                        odds: [
                            .init(value: "2.05", indicator: nil),
                            .init(value: "3.50", indicator: .up),
                            .init(value: "2.90", indicator: .down)
                        ]
                    ),
                    .init(
                        bookmaker: .betway,
                        staticOdds: nil,
                        odds: [
                            .init(value: "2.15", indicator: .up),
                            .init(value: "3.30", indicator: .down),
                            .init(value: "2.80", indicator: nil)
                        ]
                    )
                ],
                visibleCount: 2
            )
        }
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Widget - Asian Handicap") {
    ScrollView {
        FSOddsWidgetScreenshot(
            markets: ["1X2", "Over/Under", "Asian Handicap", "Both Teams"],
            columnHeaders: ["Handicap", "1", "X", "2"],
            bookmakerOdds: [
                .init(
                    bookmaker: .tipsport,
                    staticOdds: "+0.5",
                    odds: [
                        .init(value: "1.85", indicator: .up),
                        .init(value: "2.05", indicator: .down),
                        .init(value: "1.95", indicator: nil)
                    ]
                ),
                .init(
                    bookmaker: .bet365,
                    staticOdds: "-0.5",
                    odds: [
                        .init(value: "1.95", indicator: nil),
                        .init(value: "1.95", indicator: .up),
                        .init(value: "1.90", indicator: .down)
                    ]
                ),
                .init(
                    bookmaker: .betway,
                    staticOdds: "+1.5",
                    odds: [
                        .init(value: "1.50", indicator: .down),
                        .init(value: "2.50", indicator: .up),
                        .init(value: "2.00", indicator: nil)
                    ]
                )
            ]
        )
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Widget - Live Betting") {
    ScrollView {
        VStack(spacing: 16) {
            // Live match info
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    Text("Premier League")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    FSLiveBadge()

                    Spacer()

                    Text("65'")
                        .font(.headline)
                        .foregroundColor(.brandRed500)
                }

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Barcelona")
                        Text("Real Madrid")
                    }
                    .font(.headline)

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        Text("1")
                        Text("0")
                    }
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.brandRed500)
                }
            }
            .padding()
            .background(Color.white)

            // Live odds widget
            FSOddsWidgetScreenshot(
                markets: ["1X2", "Next Goal", "Total Goals", "Correct Score"],
                columnHeaders: ["", "1", "X", "2"],
                bookmakerOdds: [
                    .init(
                        bookmaker: .tipsport,
                        staticOdds: nil,
                        odds: [
                            .init(value: "1.65", indicator: .down),
                            .init(value: "4.20", indicator: .up),
                            .init(value: "4.50", indicator: .up)
                        ]
                    ),
                    .init(
                        bookmaker: .bet365,
                        staticOdds: nil,
                        odds: [
                            .init(value: "1.70", indicator: .down),
                            .init(value: "4.10", indicator: .up),
                            .init(value: "4.40", indicator: nil)
                        ]
                    )
                ],
                visibleCount: 2
            )
        }
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Widget - In Match Detail") {
    ScrollView {
        VStack(spacing: 0) {
            // Match header
            VStack(spacing: 12) {
                HStack(spacing: 8) {
                    Image("flag/USA")
                        .resizable()
                        .frame(width: 18, height: 12)

                    Text("PREMIER LEAGUE")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    FSLiveBadge()

                    Spacer()
                }

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Manchester United")
                        Text("Liverpool")
                    }
                    .font(.title3)
                    .fontWeight(.semibold)

                    Spacer()

                    VStack(spacing: 4) {
                        Text("2")
                        Text("2")
                    }
                    .font(.largeTitle)
                    .fontWeight(.bold)

                    Text("68'")
                        .font(.title3)
                        .foregroundColor(.brandRed500)
                        .padding(.leading, 8)
                }
            }
            .padding()
            .background(Color.white)

            Divider()

            // Secondary tabs for sections
            FSSecondaryTabs(
                titles: ["Summary", "Stats", "Lineup", "H2H"],
                selectedIndex: .constant(0)
            )

            Divider()

            // Odds widget
            FSOddsWidgetScreenshot(
                bookmakerOdds: [
                    .init(
                        bookmaker: .tipsport,
                        staticOdds: "1.44",
                        odds: [
                            .init(value: "1.44", indicator: .up),
                            .init(value: "1.44", indicator: .up),
                            .init(value: "1.44", indicator: .up)
                        ]
                    ),
                    .init(
                        bookmaker: .bet365,
                        staticOdds: "1.44",
                        odds: [
                            .init(value: "1.44", indicator: .up),
                            .init(value: "1.44", indicator: nil),
                            .init(value: "1.44", indicator: .down)
                        ]
                    ),
                    .init(
                        bookmaker: .betway,
                        staticOdds: "1.44",
                        odds: [
                            .init(value: "1.44", indicator: nil),
                            .init(value: "1.44", indicator: .up),
                            .init(value: "1.44", indicator: .up)
                        ]
                    )
                ]
            )

            // More sections could go here
            Color(.systemGray6).frame(height: 200)
        }
    }
    .background(Color(.systemGroupedBackground))
}
