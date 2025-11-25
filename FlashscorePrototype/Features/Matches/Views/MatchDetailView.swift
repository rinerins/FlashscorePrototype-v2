//
//  MatchDetailView.swift
//  FlashscorePrototype
//
//  Feature: Match Detail - Complete match information with odds, stats, lineup
//

import SwiftUI

struct MatchDetailView: View {

    // MARK: - Properties

    @State private var selectedTab = 0
    @State private var isFavorite = false
    @Environment(\.dismiss) private var dismiss

    let match: MatchDetail

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Match Header
            MatchHeader(
                match: match,
                isFavorite: $isFavorite,
                onBack: { dismiss() }
            )

            // Section tabs
            FSSecondaryTabs(
                titles: ["Summary", "Stats", "Lineup", "H2H", "Table"],
                selectedIndex: $selectedTab
            )

            Divider()
                .background(Color.greyA300)

            // Content
            ScrollView {
                VStack(spacing: 0) {
                    switch selectedTab {
                    case 0:
                        SummaryContent(match: match)
                    case 1:
                        StatsContent()
                    case 2:
                        LineupContent()
                    case 3:
                        H2HContent()
                    case 4:
                        TableContent()
                    default:
                        SummaryContent(match: match)
                    }
                }
            }
            .background(Color.greyA200)
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarHidden(true)
    }
}

// MARK: - Match Header

struct MatchHeader: View {
    let match: MatchDetail
    @Binding var isFavorite: Bool
    let onBack: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            // Navigation bar
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                }

                Spacer()

                HStack(spacing: 16) {
                    Button(action: {}) {
                        Image(systemName: "bell")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                    }

                    FSFavoriteButton(isActive: $isFavorite)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 60)
            .padding(.bottom, 12)

            // Competition info
            HStack(spacing: 8) {
                if let flag = match.competitionFlag {
                    Image(flag)
                        .resizable()
                        .frame(width: 18, height: 12)
                }

                Text(match.competitionName.uppercased())
                    .font(.labelLBold)
                    .foregroundColor(.chalkWhite500)

                if match.isLive {
                    Text("•")
                        .foregroundColor(.chalkWhite500)
                    Text("Round \(match.round)")
                        .font(.labelLRegular)
                        .foregroundColor(.chalkWhite500)
                }
            }
            .padding(.bottom, 16)

            // Teams and score
            HStack(spacing: 16) {
                // Home team
                VStack(spacing: 8) {
                    TeamLogo(teamName: match.homeTeam)
                    Text(match.homeTeam)
                        .font(.bodyMBold)
                        .foregroundColor(.white)
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)

                // Score
                VStack(spacing: 4) {
                    HStack(spacing: 8) {
                        Text("\(match.homeScore)")
                            .font(.inter(size: 40, weight: .bold))
                            .foregroundColor(match.isLive ? .brandRed500 : .white)

                        Text("-")
                            .font(.inter(size: 40, weight: .bold))
                            .foregroundColor(.white)

                        Text("\(match.awayScore)")
                            .font(.inter(size: 40, weight: .bold))
                            .foregroundColor(match.isLive ? .brandRed500 : .white)
                    }

                    // Match time/status
                    Text(match.matchTime)
                        .font(.bodyMBold)
                        .foregroundColor(match.isLive ? .brandRed500 : .chalkWhite500)
                }

                // Away team
                VStack(spacing: 8) {
                    TeamLogo(teamName: match.awayTeam)
                    Text(match.awayTeam)
                        .font(.bodyMBold)
                        .foregroundColor(.white)
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 20)

            // Form badges
            HStack(spacing: 24) {
                // Home form
                HStack(spacing: 4) {
                    ForEach(match.homeForm, id: \.self) { form in
                        FSFormBadge(type: formType(from: form))
                    }
                }

                Spacer()

                // Away form
                HStack(spacing: 4) {
                    ForEach(match.awayForm, id: \.self) { form in
                        FSFormBadge(type: formType(from: form))
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 16)
        }
        .background(Color.brandSlateBlack500)
    }

    private func formType(from letter: String) -> FSFormBadge.FormType {
        switch letter.uppercased() {
        case "W": return .win
        case "D": return .draw
        case "L": return .lose
        default: return .draw
        }
    }
}

// MARK: - Team Logo

struct TeamLogo: View {
    let teamName: String

    var body: some View {
        Circle()
            .fill(Color.white)
            .frame(width: 48, height: 48)
            .overlay(
                Text(String(teamName.prefix(2)).uppercased())
                    .font(.headingS)
                    .foregroundColor(.brandSlateBlack500)
            )
    }
}

// MARK: - Summary Content

struct SummaryContent: View {
    let match: MatchDetail

    var body: some View {
        VStack(spacing: 0) {
            // Odds Widget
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

            // Match Events Section
            FSSectionHeader(title: "Match Events")

            VStack(spacing: 0) {
                MatchEventRow(
                    minute: "23'",
                    event: .goal,
                    playerName: "Marcus Rashford",
                    isHome: true,
                    score: "1 - 0"
                )

                Divider()
                    .padding(.horizontal, 16)

                MatchEventRow(
                    minute: "45+2'",
                    event: .goal,
                    playerName: "Mohamed Salah",
                    isHome: false,
                    score: "1 - 1"
                )

                Divider()
                    .padding(.horizontal, 16)

                MatchEventRow(
                    minute: "67'",
                    event: .yellowCard,
                    playerName: "Virgil van Dijk",
                    isHome: false,
                    score: nil
                )

                Divider()
                    .padding(.horizontal, 16)

                MatchEventRow(
                    minute: "78'",
                    event: .goal,
                    playerName: "Bruno Fernandes",
                    isHome: true,
                    score: "2 - 1"
                )

                Divider()
                    .padding(.horizontal, 16)

                MatchEventRow(
                    minute: "89'",
                    event: .goal,
                    playerName: "Darwin Núñez",
                    isHome: false,
                    score: "2 - 2"
                )
            }
            .background(Color.white)

            // Player Ratings Section
            FSSectionHeader(
                title: "Player Ratings",
                trailingContent: .label("VIEW ALL")
            )

            VStack(spacing: 0) {
                PlayerRatingRow(
                    playerName: "Bruno Fernandes",
                    teamName: match.homeTeam,
                    rating: 8.5,
                    ratingType: .a
                )

                Divider()
                    .padding(.horizontal, 16)

                PlayerRatingRow(
                    playerName: "Mohamed Salah",
                    teamName: match.awayTeam,
                    rating: 8.2,
                    ratingType: .a
                )

                Divider()
                    .padding(.horizontal, 16)

                PlayerRatingRow(
                    playerName: "Marcus Rashford",
                    teamName: match.homeTeam,
                    rating: 7.8,
                    ratingType: .b
                )
            }
            .background(Color.white)

            // Quick Stats Section
            FSSectionHeader(
                title: "Quick Stats",
                trailingContent: .disclosure
            )

            VStack(spacing: 12) {
                StatRow(homeValue: "58%", label: "Possession", awayValue: "42%")
                StatRow(homeValue: "15", label: "Shots", awayValue: "12")
                StatRow(homeValue: "6", label: "Shots on Target", awayValue: "5")
                StatRow(homeValue: "7", label: "Corners", awayValue: "4")
            }
            .padding(16)
            .background(Color.white)

            Spacer()
                .frame(height: 32)
        }
    }
}

// MARK: - Match Event Row

struct MatchEventRow: View {
    enum EventType {
        case goal
        case yellowCard
        case redCard
        case substitution
    }

    let minute: String
    let event: EventType
    let playerName: String
    let isHome: Bool
    let score: String?

    var body: some View {
        HStack(spacing: 12) {
            if isHome {
                eventContent
                Spacer()
            } else {
                Spacer()
                eventContent
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private var eventContent: some View {
        HStack(spacing: 8) {
            Text(minute)
                .font(.captionMBold)
                .foregroundColor(.greyC500)
                .frame(width: 40, alignment: isHome ? .leading : .trailing)

            eventIcon
                .frame(width: 20, height: 20)

            VStack(alignment: isHome ? .leading : .trailing, spacing: 2) {
                Text(playerName)
                    .font(.bodyMBold)
                    .foregroundColor(.brandSlateBlack500)

                if let score = score {
                    Text(score)
                        .font(.captionMBold)
                        .foregroundColor(.brandRed500)
                }
            }
        }
    }

    private var eventIcon: some View {
        Group {
            switch event {
            case .goal:
                Image(systemName: "soccerball")
                    .foregroundColor(.brandSlateBlack500)
            case .yellowCard:
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color.yellow500)
                    .frame(width: 12, height: 16)
            case .redCard:
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color.red500)
                    .frame(width: 12, height: 16)
            case .substitution:
                Image(systemName: "arrow.left.arrow.right")
                    .foregroundColor(.green700)
            }
        }
    }
}

// MARK: - Player Rating Row

struct PlayerRatingRow: View {
    let playerName: String
    let teamName: String
    let rating: Double
    let ratingType: FSRatingBadge.RatingType

    var body: some View {
        HStack(spacing: 12) {
            // Player avatar placeholder
            Circle()
                .fill(Color.greyA300)
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: "person.fill")
                        .foregroundColor(.greyC500)
                )

            VStack(alignment: .leading, spacing: 2) {
                Text(playerName)
                    .font(.bodyMBold)
                    .foregroundColor(.brandSlateBlack500)

                Text(teamName)
                    .font(.captionMRegular)
                    .foregroundColor(.greyC500)
            }

            Spacer()

            FSRatingBadge(
                size: .large, type: ratingType
            )
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

// MARK: - Stat Row

struct StatRow: View {
    let homeValue: String
    let label: String
    let awayValue: String

    var body: some View {
        HStack {
            Text(homeValue)
                .font(.bodyMBold)
                .foregroundColor(.brandSlateBlack500)
                .frame(width: 50, alignment: .leading)

            Spacer()

            Text(label)
                .font(.captionMRegular)
                .foregroundColor(.greyC500)

            Spacer()

            Text(awayValue)
                .font(.bodyMBold)
                .foregroundColor(.brandSlateBlack500)
                .frame(width: 50, alignment: .trailing)
        }
    }
}

// MARK: - Placeholder Content Views

struct StatsContent: View {
    var body: some View {
        VStack(spacing: 0) {
            FSSectionHeader(title: "Statistics")

            VStack(spacing: 16) {
                StatRow(homeValue: "58%", label: "Possession", awayValue: "42%")
                StatRow(homeValue: "15", label: "Total Shots", awayValue: "12")
                StatRow(homeValue: "6", label: "Shots on Target", awayValue: "5")
                StatRow(homeValue: "9", label: "Shots off Target", awayValue: "7")
                StatRow(homeValue: "7", label: "Corners", awayValue: "4")
                StatRow(homeValue: "12", label: "Fouls", awayValue: "9")
                StatRow(homeValue: "1", label: "Yellow Cards", awayValue: "2")
                StatRow(homeValue: "0", label: "Red Cards", awayValue: "0")
                StatRow(homeValue: "2", label: "Offsides", awayValue: "3")
            }
            .padding(16)
            .background(Color.white)
        }
    }
}

struct LineupContent: View {
    var body: some View {
        VStack(spacing: 16) {
            FSSectionHeader(title: "Lineup")

            Text("Lineup content coming soon...")
                .font(.bodyMRegular)
                .foregroundColor(.greyC500)
                .frame(maxWidth: .infinity, minHeight: 200)
                .background(Color.white)
        }
    }
}

struct H2HContent: View {
    var body: some View {
        VStack(spacing: 16) {
            FSSectionHeader(title: "Head to Head")

            Text("H2H content coming soon...")
                .font(.bodyMRegular)
                .foregroundColor(.greyC500)
                .frame(maxWidth: .infinity, minHeight: 200)
                .background(Color.white)
        }
    }
}

struct TableContent: View {
    var body: some View {
        VStack(spacing: 16) {
            FSSectionHeader(title: "League Table")

            Text("Table content coming soon...")
                .font(.bodyMRegular)
                .foregroundColor(.greyC500)
                .frame(maxWidth: .infinity, minHeight: 200)
                .background(Color.white)
        }
    }
}

// MARK: - Match Detail Model

struct MatchDetail {
    let homeTeam: String
    let awayTeam: String
    let homeScore: Int
    let awayScore: Int
    let matchTime: String
    let isLive: Bool
    let competitionName: String
    let competitionFlag: String?
    let round: Int
    let homeForm: [String]
    let awayForm: [String]
}

// MARK: - Preview

#Preview("Match Detail - Live") {
    MatchDetailView(
        match: MatchDetail(
            homeTeam: "Manchester United",
            awayTeam: "Liverpool",
            homeScore: 2,
            awayScore: 2,
            matchTime: "78'",
            isLive: true,
            competitionName: "Premier League",
            competitionFlag: "England",
            round: 12,
            homeForm: ["W", "W", "D", "L", "W"],
            awayForm: ["W", "D", "W", "W", "L"]
        )
    )
}

#Preview("Match Detail - Finished") {
    MatchDetailView(
        match: MatchDetail(
            homeTeam: "Barcelona",
            awayTeam: "Real Madrid",
            homeScore: 3,
            awayScore: 1,
            matchTime: "FT",
            isLive: false,
            competitionName: "La Liga",
            competitionFlag: "Spain",
            round: 10,
            homeForm: ["W", "W", "W", "D", "W"],
            awayForm: ["L", "W", "D", "W", "L"]
        )
    )
}

#Preview("Match Detail - Upcoming") {
    MatchDetailView(
        match: MatchDetail(
            homeTeam: "Bayern Munich",
            awayTeam: "Dortmund",
            homeScore: 0,
            awayScore: 0,
            matchTime: "20:30",
            isLive: false,
            competitionName: "Bundesliga",
            competitionFlag: "Germany",
            round: 15,
            homeForm: ["W", "W", "W", "W", "D"],
            awayForm: ["W", "L", "W", "D", "W"]
        )
    )
}
