//
//  FSOddsWidget.swift
//  FlashscorePrototype
//
//  Component: Odds Widget (Betting odds display)
//  Category: Widget
//  Figma Node ID: 36205:72058 🔑 PRIMARY KEY
//  Figma Component: "Odds/Widget"
//  SwiftUI Name: FSOddsWidget ✅ (Correct naming)
//

import SwiftUI

/// Odds widget displaying betting markets and bookmaker odds
/// Implementation based directly on Figma design
struct FSOddsWidget: View {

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
    let insights: [FSMatchInsight]

    // MARK: - Initialization

    init(
        markets: [String] = ["1X2", "Over/Under", "Asian Handicap", "Both Teams to Score"],
        columnHeaders: [String] = ["Handicap", "1", "X", "2"],
        bookmakerOdds: [BookmakerOdds],
        visibleCount: Int = 3,
        insights: [FSMatchInsight] = []
    ) {
        self.markets = markets
        self.columnHeaders = columnHeaders
        self.bookmakerOdds = bookmakerOdds
        self.visibleCount = visibleCount
        self.insights = insights
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Section header
            HeadersListMain(
                title: "Pre-match Odds",
                showInfoIcon: false,
                trailingLabel: "Advertisement",
                showBottomDivider: true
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

                // Match Insights (if provided)
                if !insights.isEmpty {
                    VStack(spacing: 12) {
                        ForEach(insights.indices, id: \.self) { index in
                            insights[index]
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                }

                // Show more button
                if bookmakerOdds.count > visibleCount {
                    Button(action: {
                        withAnimation {
                            isExpanded.toggle()
                        }
                    }) {
                        HStack(spacing: 4) {
                            Text(isExpanded ? "Show less odds" : "Show more odds")
                                .font(.bodyMBold)
                                .foregroundColor(.brandSlateBlack500)

                            FSIconContainer(
                                customIcon: isExpanded ? "action-navigation-arrow-up" : "action-navigation-arrow-down",
                                size: .s14,
                                color: .brandSlateBlack500
                            )
                        }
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
    let odds: FSOddsWidget.BookmakerOdds

    var body: some View {
        VStack(spacing: 8) {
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
            }
            .frame(height: 32)

            // CTA button (if shown)
            if odds.showButton {
                // Button spanning from logo to last odds cell
                FSBookmakerButton(
                    text: "Place a Bet",
                    bookmaker: odds.bookmaker,
                    fullWidth: true
                ) {
                    print("Opening \(odds.bookmaker.rawValue) betting page")
                }
                .padding(.bottom, 4)
            }
        }
        .padding(.vertical, odds.showButton ? 8 : 6)
    }
}

// MARK: - Preview

#Preview("Odds Widget - Default") {
    ScrollView {
        FSOddsWidget(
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

#Preview("Odds Widget - 1X2 Market") {
    ScrollView {
        FSOddsWidget(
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

#Preview("Odds Widget - Asian Handicap") {
    ScrollView {
        FSOddsWidget(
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

#Preview("Pre-match Odds - Scheduled Match") {
    ScrollView {
        FSOddsWidget(
            markets: ["1X2", "OVER/UNDER", "ASIAN HANDICAP", "BOTH TEAMS TO S..."],
            columnHeaders: ["", "1", "X", "2"],
            bookmakerOdds: [
                .init(
                    bookmaker: .bet365,
                    handicap: nil,
                    odds: [
                        .init(value: "1.29", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "5.75", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "9.50", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: true
                ),
                .init(
                    bookmaker: .betMGM,
                    handicap: nil,
                    odds: [
                        .init(value: "1.29", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "6.25", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "9.00", hasIndicator: true, indicatorDirection: .down)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .betFred,
                    handicap: nil,
                    odds: [
                        .init(value: "1.29", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "6.00", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "10.00", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .betway,
                    handicap: nil,
                    odds: [
                        .init(value: "1.29", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "6.00", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "8.50", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .ladbrokers,
                    handicap: nil,
                    odds: [
                        .init(value: "1.28", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "6.00", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "9.00", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: false
                )
            ],
            visibleCount: 3
        )
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Pre-match Odds - With Match Insights") {
    ScrollView {
        FSOddsWidget(
            markets: ["1X2", "OVER/UNDER", "ASIAN HANDICAP", "BOTH TEAMS TO S..."],
            columnHeaders: ["", "1", "X", "2"],
            bookmakerOdds: [
                .init(
                    bookmaker: .bet365,
                    handicap: nil,
                    odds: [
                        .init(value: "1.29", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "5.75", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "9.50", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: true
                ),
                .init(
                    bookmaker: .betMGM,
                    handicap: nil,
                    odds: [
                        .init(value: "1.29", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "6.25", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "9.00", hasIndicator: true, indicatorDirection: .down)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .betFred,
                    handicap: nil,
                    odds: [
                        .init(value: "1.29", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "6.00", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "10.00", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .betway,
                    handicap: nil,
                    odds: [
                        .init(value: "1.29", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "6.00", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "8.50", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: false
                ),
                .init(
                    bookmaker: .ladbrokers,
                    handicap: nil,
                    odds: [
                        .init(value: "1.28", hasIndicator: true, indicatorDirection: .down),
                        .init(value: "6.00", hasIndicator: true, indicatorDirection: .up),
                        .init(value: "9.00", hasIndicator: true, indicatorDirection: .up)
                    ],
                    showButton: false
                )
            ],
            visibleCount: 3,
            insights: [
                FSMatchInsight(
                    rows: [
                        .init(
                            leadingIcon: .teamLogo("RealMadrid"),
                            text: .init([
                                .init("Real Madrid", bold: true),
                                .init(" has 77% win probability. They won most past meetings with "),
                                .init("Osasuna", bold: true),
                                .init(" despite opponent's strong defence that always limits Madrid's attacking power and keeps the number of goals scored below 2.5.")
                            ])
                        )
                    ],
                    showAIBadge: true
                )
            ]
        )
    }
    .background(Color(.systemGroupedBackground))
}
