//
//  ScheduledMatchDetailView.swift
//  FlashscorePrototype
//
//  Feature: Match Detail - Scheduled Match (Pre-match state)
//  Shows: Prediction, Odds, Streaming options, and Match Information
//

import SwiftUI

struct ScheduledMatchDetailView: View {

    // MARK: - State

    @State private var isHomeFavorite: Bool = false
    @State private var isAwayFavorite: Bool = false
    @State private var selectedTab = 0
    @State private var isInsightsExpanded = false
    @State private var selectedArticle: NewsArticle?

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
        .navigationDestination(item: $selectedArticle) { article in
            ArticleDetailView(article: article)
        }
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

                // Streaming Widget
                FSStreamingWidget(
                    streamingProviders: ["ESPN+", "DAZN", "Paramount+", "FuboTV"],
                    showGamblingSentence: true,
                    showBottomPadding: false,
                    showSeparator: false
                )

                // Match Information Widget
                FSMatchInformationRowWidget(
                    rows: [
                        .referee(name: "Hernández M.", flagName: "Spain"),
                        .venue(name: "Santiago Bernabéu", city: "Madrid"),
                        .capacity(value: "81 044")
                    ],
                    showSeparator: true
                )

                // Flashscore News Section
                newsSection
            }

        case 1: // Stats
            VStack(alignment: .leading, spacing: 12) {
                Text("Pre-Match Statistics")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Statistics will be available closer to match time")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                // Flashscore News Section
                newsSection
            }

        case 2: // Lineup
            VStack(alignment: .leading, spacing: 12) {
                Text("Team Lineups")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Lineups will be announced before kickoff")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                // Flashscore News Section
                newsSection
            }

        case 3: // H2H
            VStack(alignment: .leading, spacing: 12) {
                Text("Head to Head")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("H2H content will be displayed here")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                // Flashscore News Section
                newsSection
            }

        case 4: // Table
            VStack(alignment: .leading, spacing: 12) {
                Text("League Table")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Table content will be displayed here")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                // Flashscore News Section
                newsSection
            }

        default: // More
            VStack(alignment: .leading, spacing: 12) {
                Text("More Options")
                    .font(.headingL)
                    .foregroundColor(.brandSlateBlack500)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                Text("Additional content options")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                // Flashscore News Section
                newsSection
            }
        }
    }

    // MARK: - News Section

    private var newsSection: some View {
        VStack(spacing: 0) {
            FSHeadersListSection(
                title: "Flashscore News"
            )

            VStack(spacing: 0) {
                // Article 1
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline: "Lionel Messi scores stunning stoppage-time winner on Inter Miami debut",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: true,
                    onTap: {
                        selectedArticle = MockNewsData.articles.filter { $0.category == .football }[0]
                    }
                )

                // Article 2
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline: "Transfer News LIVE: Al-Nassr pouncing on Laporta, Neymar completes move to Al Hilal",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: true,
                    onTap: {
                        selectedArticle = MockNewsData.articles.filter { $0.category == .football }[1]
                    }
                )

                // Article 3
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline: "Manchester City complete treble with Champions League victory",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: false,
                    onTap: {
                        selectedArticle = MockNewsData.articles.filter { $0.category == .football }[2]
                    }
                )
            }
        }
    }
}

#Preview("Scheduled Match Detail") {
    NavigationStack {
        ScheduledMatchDetailView()
    }
}
