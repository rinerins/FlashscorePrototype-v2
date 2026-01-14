//
//  MatchDetailView.swift
//  FlashscorePrototype
//
//  Feature: Match Detail - Router for different match states
//
//  Match States:
//  - Scheduled: ScheduledMatchDetailView.swift (Pre-match with predictions, odds, streaming)
//  - Live: LiveMatchDetailView.swift (In-progress with live updates) - TODO
//  - Finished: FinishedMatchDetailView.swift (Post-match with summary, stats)
//

import SwiftUI

/// Router view that displays the appropriate match detail view based on match state
struct MatchDetailView: View {

    enum MatchState {
        case scheduled
        case live
        case finished
    }

    let matchState: MatchState

    init(matchState: MatchState = .scheduled) {
        self.matchState = matchState
    }

    var body: some View {
        switch matchState {
        case .scheduled:
            ScheduledMatchDetailView()
        case .live:
            // TODO: Implement LiveMatchDetailView
            ScheduledMatchDetailView() // Placeholder
        case .finished:
            FinishedMatchDetailView()
        }
    }
}

// MARK: - Legacy MatchDetailView (Deprecated - Use ScheduledMatchDetailView)

struct MatchDetailView_Legacy: View {

    // MARK: - State

    @State private var isHomeFavorite: Bool = false
    @State private var isAwayFavorite: Bool = false
    @State private var selectedTab = 0
    @State private var isInsightsExpanded = false

    // MARK: - Data

    private let tabs = [
        FSPrimaryTabs.TabItem(title: "Preview"),
        FSPrimaryTabs.TabItem(title: "Stats"),
        FSPrimaryTabs.TabItem(title: "Lineup"),
        FSPrimaryTabs.TabItem(title: "H2H"),
        FSPrimaryTabs.TabItem(title: "Table"),
        FSPrimaryTabs.TabItem(title: "More", hasMore: true)
    ]

    // MARK: - Body

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Match Score Box - Scheduled State
                FSMatchScoreBox(
                    homeTeam: .init(
                        name: "Real Madrid",
                        logo: "Real",
                        subInfo: nil,
                        highlighted: false
                    ),
                    awayTeam: .init(
                        name: "Osasuna",
                        logo: "Osasuna",
                        subInfo: nil,
                        highlighted: false
                    ),
                    score: .init(
                        homeScore: nil,
                        awayScore: nil,
                        dateTime: "19.08. 21:00",
                        status: nil,
                        isLive: false,
                        countdown: "Starts in 2 hours"
                    ),
                    competition: .init(
                        flagIcon: "Spain",
                        countryName: "Spain",
                        competitionName: "LaLiga",
                        round: "Round 1"
                    ),
                    infoBoxText: nil,
                    isHomeFavorite: $isHomeFavorite,
                    isAwayFavorite: $isAwayFavorite,
                    onCompetitionTap: {}
                )

                // Primary Tabs
                FSPrimaryTabs(
                    tabs: tabs,
                    selectedIndex: $selectedTab
                )

                // Tab Content
                tabContent
            }
        }
        .background(Color.greyA200)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Image("flashscore-default-positive")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 24)
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundColor(.brandSlateBlack500)
                }
            }
        }
    }

    // MARK: - Tab Content

    @ViewBuilder
    private var tabContent: some View {
        switch selectedTab {
        case 0: // Preview
            VStack(spacing: 12) {
                // Match Prediction Widget (first widget below tabs)
                FSMatchPrediction(
                    predictedGoals: .init(
                        homeValue: 1.5,
                        awayValue: 0.4,
                        homeTeamLogo: "RealMadrid",
                        awayTeamLogo: "Osasuna"
                    ),
                    insights: FSMatchInsight(
                        rows: [
                            .init(
                                leadingIcon: .sportIcon("sport-soccer"),
                                text: .init([
                                    .init("Most likely outcomes 1:0 or 2:1", bold: true),
                                    .init(" for Madrid.")
                                ])
                            ),
                            .init(
                                leadingIcon: .teamLogo("RealMadrid"),
                                text: .init([
                                    .init("Madrid ", bold: true),
                                    .init("missing Bellingham (0.5 goals / match).")
                                ])
                            ),
                            .init(
                                leadingIcon: .teamLogo("Osasuna"),
                                text: .init([
                                    .init("Osasuna", bold: true),
                                    .init(" creates fewer chances but is effective.")
                                ])
                            )
                        ],
                        showAIBadge: false,
                        expandButton: .init(text: "Show more insights", isExpanded: false) {
                            // Expand action handled by state
                        }
                    )
                )

                // Pre-match Odds Widget with Insights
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
                        // Match insight as shown in Figma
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

        case 1: // Stats
            VStack(alignment: .leading, spacing: 16) {
                Text("Pre-Match Statistics")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Statistics will be available closer to match time")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }

        case 2: // Lineup
            VStack(alignment: .leading, spacing: 16) {
                Text("Team Lineups")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Lineups will be announced before kickoff")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }

        case 3: // H2H
            VStack(alignment: .leading, spacing: 16) {
                Text("Head to Head")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("H2H content will be displayed here")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }

        case 4: // Table
            VStack(alignment: .leading, spacing: 16) {
                Text("League Table")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Table content will be displayed here")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }

        default: // More
            VStack(alignment: .leading, spacing: 16) {
                Text("More Options")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Additional content options")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }
        }
    }
}

#Preview("Match Detail - Scheduled") {
    NavigationStack {
        MatchDetailView(matchState: .scheduled)
    }
}

#Preview("Match Detail - Finished") {
    NavigationStack {
        MatchDetailView(matchState: .finished)
    }
}

// MARK: - Finished Match Detail View

struct FinishedMatchDetailView: View {
    @State private var isHomeFavorite: Bool = false
    @State private var isAwayFavorite: Bool = false
    @State private var selectedTab = 0

    private let tabs = [
        FSPrimaryTabs.TabItem(title: "Summary"),
        FSPrimaryTabs.TabItem(title: "Stats"),
        FSPrimaryTabs.TabItem(title: "Lineup"),
        FSPrimaryTabs.TabItem(title: "H2H"),
        FSPrimaryTabs.TabItem(title: "Table"),
        FSPrimaryTabs.TabItem(title: "More", hasMore: true)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Match Score Box - Finished State
                FSMatchScoreBox(
                    homeTeam: .init(
                        name: "France",
                        logo: "France",
                        subInfo: nil,
                        highlighted: false
                    ),
                    awayTeam: .init(
                        name: "Croatia",
                        logo: "Croatia",
                        subInfo: nil,
                        highlighted: false
                    ),
                    score: .init(
                        homeScore: 4,
                        awayScore: 2,
                        dateTime: "15.07.2018 18:00",
                        status: "Finished",
                        isLive: false
                    ),
                    competition: .init(
                        flagIcon: "World",
                        countryName: "World",
                        competitionName: "World Cup",
                        round: "Final"
                    ),
                    infoBoxText: "Final result only",
                    isHomeFavorite: $isHomeFavorite,
                    isAwayFavorite: $isAwayFavorite,
                    onCompetitionTap: {}
                )

                // Primary Tabs
                FSPrimaryTabs(
                    tabs: tabs,
                    selectedIndex: $selectedTab
                )

                // Tab Content
                tabContent
            }
        }
        .background(Color.greyA200)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Image("flashscore-default-positive")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 24)
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundColor(.brandSlateBlack500)
                }
            }
        }
    }

    @ViewBuilder
    private var tabContent: some View {
        switch selectedTab {
        case 0: // Summary
            VStack(spacing: 12) {
                // Odds Widget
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
                            bookmaker: .tipsport,
                            handicap: nil,
                            odds: [
                                .init(value: "2.05", hasIndicator: true, indicatorDirection: .up),
                                .init(value: "3.30", hasIndicator: false, indicatorDirection: nil),
                                .init(value: "2.90", hasIndicator: false, indicatorDirection: nil)
                            ],
                            showButton: false
                        ),
                        .init(
                            bookmaker: .tipsport,
                            handicap: nil,
                            odds: [
                                .init(value: "2.15", hasIndicator: false, indicatorDirection: nil),
                                .init(value: "3.45", hasIndicator: true, indicatorDirection: .down),
                                .init(value: "2.80", hasIndicator: true, indicatorDirection: .up)
                            ],
                            showButton: false
                        ),
                        .init(
                            bookmaker: .tipsport,
                            handicap: nil,
                            odds: [
                                .init(value: "2.08", hasIndicator: false, indicatorDirection: nil),
                                .init(value: "3.35", hasIndicator: false, indicatorDirection: nil),
                                .init(value: "2.88", hasIndicator: false, indicatorDirection: nil)
                            ],
                            showButton: false
                        )
                    ],
                    visibleCount: 3
                )

                // Placeholder for more summary content
                VStack(spacing: 16) {
                    Text("More summary content will be added here")
                        .font(.bodyMRegular)
                        .foregroundColor(.greyC500)
                        .padding(.top, 32)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 16)
            }

        case 1: // Stats
            VStack(alignment: .leading, spacing: 16) {
                Text("Match Statistics")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Statistics content will be displayed here")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }

        case 2: // Lineup
            VStack(alignment: .leading, spacing: 16) {
                Text("Team Lineups")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Lineup content will be displayed here")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }

        case 3: // H2H
            VStack(alignment: .leading, spacing: 16) {
                Text("Head to Head")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("H2H content will be displayed here")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }

        case 4: // Table
            VStack(alignment: .leading, spacing: 16) {
                Text("League Table")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Table content will be displayed here")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }

        default: // More
            VStack(alignment: .leading, spacing: 16) {
                Text("More Options")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Additional content options")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
            }
        }
    }
}
