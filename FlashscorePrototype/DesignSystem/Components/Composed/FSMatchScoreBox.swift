//
//  FSMatchScoreBox.swift
//  FlashscorePrototype
//
//  Component: Match Score Box - Complete header for match detail
//  Category: Composed
//  Figma Node ID: 6249:87013 🔑 PRIMARY KEY
//  Figma Component: "Widgets/MatchScoreBox"
//  SwiftUI Name: FSMatchScoreBox ✅ (Correct naming - matches FSWidgetsMatchScoreBox)
//

import SwiftUI

/// FlashScore Match Score Box component
/// Displays complete match information including teams, score, competition, and status
/// Composes from: FSCompetitionHeader, FSFavoriteButton, FSAssetContainer
struct FSMatchScoreBox: View {

    // MARK: - Properties

    let homeTeam: TeamInfo
    let awayTeam: TeamInfo
    let score: ScoreInfo
    let competition: CompetitionInfo
    let infoBoxText: String?

    @Binding var isHomeFavorite: Bool
    @Binding var isAwayFavorite: Bool

    let onCompetitionTap: () -> Void

    // MARK: - Initialization

    init(
        homeTeam: TeamInfo,
        awayTeam: TeamInfo,
        score: ScoreInfo,
        competition: CompetitionInfo,
        infoBoxText: String? = nil,
        isHomeFavorite: Binding<Bool>,
        isAwayFavorite: Binding<Bool>,
        onCompetitionTap: @escaping () -> Void = {}
    ) {
        self.homeTeam = homeTeam
        self.awayTeam = awayTeam
        self.score = score
        self.competition = competition
        self.infoBoxText = infoBoxText
        self._isHomeFavorite = isHomeFavorite
        self._isAwayFavorite = isAwayFavorite
        self.onCompetitionTap = onCompetitionTap
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Competition Header - Using FSCompetitionHeader
            FSCompetitionHeader(
                flagIcon: competition.flagIcon,
                countryName: competition.countryName,
                competitionName: competition.competitionName,
                round: competition.round,
                onTap: onCompetitionTap
            )

            // Participants (Teams + Score + Names)
            participantsSection
                .padding(.top, 12)

            // Info Boxes
            if let infoBoxText = infoBoxText {
                infoBoxSection(text: infoBoxText)
                    .padding(.top, 12)
                    .padding(.horizontal, 16)
            }
        }.padding(.bottom, 24)

        .background(Color.greyA200)
        .frame(maxWidth: .infinity)
    }

    // MARK: - Participants Section

    private var participantsSection: some View {
        HStack(spacing: 0) {
            // Home Team Container
            participantContainer(
                team: homeTeam,
                isFavorite: $isHomeFavorite,
                alignment: .leading
            )

            // Score Container
            scoreContainer
                .frame(maxWidth: 151)

            // Away Team Container
            participantContainer(
                team: awayTeam,
                isFavorite: $isAwayFavorite,
                alignment: .trailing
            )
        }
    }

    // MARK: - Participant Container

    private func participantContainer(
        team: TeamInfo,
        isFavorite: Binding<Bool>,
        alignment: HorizontalAlignment
    ) -> some View {
        HStack(spacing: 0) {
            if alignment == .leading {
                // Home team: star on left, logo + name in VStack on right
                HStack(spacing: 0) {
                    favoriteButtonContainer(isActive: isFavorite)
                        .frame(width: 44)

                    VStack(spacing: 4) {
                        teamLogoContainer(team: team)
                        teamName(team: team, alignment: .center)
                    }
                    .padding(.top, 6)
                }
            } else {
                // Away team: logo + name in VStack on left, star on right
                HStack(spacing: 0) {
                    VStack(spacing: 4) {
                        teamLogoContainer(team: team)
                        teamName(team: team, alignment: .center)
                    }
                    .padding(.top, 6)

                    favoriteButtonContainer(isActive: isFavorite)
                        .frame(width: 44)
                }
            }
        }
    }

    // MARK: - Team Logo Container

    private func teamLogoContainer(team: TeamInfo) -> some View {
        ZStack {
            // Using FSAssetContainer for the logo
            if let logoName = team.logo {
                FSAssetContainer(
                    variant: .logo(logoName),
                    size: .large
                )
            } else {
                // Placeholder with team initials
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white)
                        .frame(width: 64, height: 64)

                    Text(String(team.name.prefix(2)).uppercased())
                        .font(.headingL)
                        .foregroundColor(.greyC500)
                }
            }
        }
    }

    // MARK: - Favorite Button Container

    private func favoriteButtonContainer(isActive: Binding<Bool>) -> some View {
        // Using FSFavoriteButton
        FSFavoriteButton(isActive: isActive)
    }

    // MARK: - Score Container

    private var scoreContainer: some View {
        VStack(spacing: 2) {
            // Date/Time
            Text(score.dateTime)
                .font(.labelLBold)
                .foregroundColor(.greyB500)
                .lineLimit(1)
                .frame(height: 16)

            // Score Values or Dash (for scheduled matches)
            Group {
                if let homeScore = score.homeScore, let awayScore = score.awayScore {
                    // Match has scores (live or finished)
                    HStack(spacing: 2) {
                        Text("\(homeScore)")
                            .font(.scoreXL)
                            .foregroundColor(score.isLive ? .brandRed500 : .brandSlateBlack500)
                            .frame(width: 54, alignment: .trailing)

                        Text("-")
                            .font(.scoreXL)
                            .foregroundColor(score.isLive ? .brandRed500 : .brandSlateBlack500)
                            .frame(width: 16, alignment: .center)

                        Text("\(awayScore)")
                            .font(.scoreXL)
                            .foregroundColor(score.isLive ? .brandRed500 : .brandSlateBlack500)
                            .frame(width: 54, alignment: .leading)
                    }
                } else {
                    // Scheduled match - show countdown or dash
                    if let countdown = score.countdown {
                        Text(countdown)
                            .font(.bodyMBold)
                            .foregroundColor(.greyB500)
                    } else {
                        Text("-")
                            .font(.scoreXL)
                            .foregroundColor(.greyB500)
                    }
                }
            }
            .frame(height: 40)

            // Status
            Text(score.status ?? "")
                .font(.labelLBold)
                .foregroundColor(.greyB500)
                .lineLimit(1)
                .frame(height: 16)
        }
        .frame(height: 76)
    }

    // MARK: - Team Name

    private func teamName(team: TeamInfo, alignment: Alignment) -> some View {
        VStack(spacing: 4) {
            Text(team.name)
                .font(team.highlighted ? .captionLBold : .captionLRegular)
                .foregroundColor(.brandSlateBlack500)
                .multilineTextAlignment(.center)
                .lineLimit(1)

            if let subInfo = team.subInfo {
                Text(subInfo)
                    .font(.labelLRegular)
                    .foregroundColor(.greyC500)
                    .multilineTextAlignment(.center)
                    .lineLimit(1)
            }
        }
    }

    // MARK: - Info Box Section

    private func infoBoxSection(text: String) -> some View {
        HStack {
            Spacer()
            Text(text)
                .font(.labelLRegular)
                .foregroundColor(.brandSlateBlack500)
                .padding(.horizontal, 12)
                .padding(.vertical, 5)
                .background(
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.greyA300)
                )
            Spacer()
        }
    }
}

// MARK: - Supporting Types

extension FSMatchScoreBox {
    /// Team information for match participants
    struct TeamInfo {
        let name: String
        let logo: String?
        let subInfo: String?
        let highlighted: Bool

        init(
            name: String,
            logo: String? = nil,
            subInfo: String? = nil,
            highlighted: Bool = false
        ) {
            self.name = name
            self.logo = logo
            self.subInfo = subInfo
            self.highlighted = highlighted
        }
    }

    /// Score information for the match
    struct ScoreInfo {
        let homeScore: Int?
        let awayScore: Int?
        let dateTime: String
        let status: String?
        let isLive: Bool
        let countdown: String? // e.g., "Starts in 2 hours"

        init(
            homeScore: Int? = nil,
            awayScore: Int? = nil,
            dateTime: String,
            status: String? = nil,
            isLive: Bool = false,
            countdown: String? = nil
        ) {
            self.homeScore = homeScore
            self.awayScore = awayScore
            self.dateTime = dateTime
            self.status = status
            self.isLive = isLive
            self.countdown = countdown
        }
    }

    /// Competition information
    struct CompetitionInfo {
        let flagIcon: String
        let countryName: String
        let competitionName: String
        let round: String?

        init(
            flagIcon: String,
            countryName: String,
            competitionName: String,
            round: String? = nil
        ) {
            self.flagIcon = flagIcon
            self.countryName = countryName
            self.competitionName = competitionName
            self.round = round
        }
    }
}

// MARK: - Preview

#Preview("Match Score Box - Finished") {
    FSMatchScoreBox(
        homeTeam: .init(
            name: "Liverpool",
            logo: "Liverpool",
            subInfo: nil,
            highlighted: false
        ),
        awayTeam: .init(
            name: "Man United",
            logo: "Man United",
            subInfo: nil,
            highlighted: true
        ),
        score: .init(
            homeScore: 2,
            awayScore: 3,
            dateTime: "29.1.2021 15:00",
            status: "Finished",
            isLive: false
        ),
        competition: .init(
            flagIcon: "England",
            countryName: "England",
            competitionName: "Premier League",
            round: "Round 36"
        ),
        infoBoxText: "Final result only",
        isHomeFavorite: .constant(false),
        isAwayFavorite: .constant(true)
    )
}

#Preview("Match Score Box - Live") {
    FSMatchScoreBox(
        homeTeam: .init(
            name: "Barcelona",
            logo: "Barcelona",
            subInfo: nil,
            highlighted: false
        ),
        awayTeam: .init(
            name: "Real Madrid",
            logo: "Real",
            subInfo: nil,
            highlighted: false
        ),
        score: .init(
            homeScore: 1,
            awayScore: 1,
            dateTime: "Today",
            status: "45'",
            isLive: true
        ),
        competition: .init(
            flagIcon: "Spain",
            countryName: "Spain",
            competitionName: "La Liga",
            round: "Round 12"
        ),
        infoBoxText: nil,
        isHomeFavorite: .constant(true),
        isAwayFavorite: .constant(false)
    )
}

#Preview("Match Score Box - No Logos") {
    FSMatchScoreBox(
        homeTeam: .init(
            name: "Arsenal",
            logo: nil,
            subInfo: "ATP: 6.",
            highlighted: false
        ),
        awayTeam: .init(
            name: "Chelsea",
            logo: nil,
            subInfo: "ATP: 3.",
            highlighted: true
        ),
        score: .init(
            homeScore: 0,
            awayScore: 0,
            dateTime: "Tomorrow 20:00",
            status: "Upcoming",
            isLive: false
        ),
        competition: .init(
            flagIcon: "England",
            countryName: "England",
            competitionName: "FA Cup",
            round: "Semi-Final"
        ),
        infoBoxText: nil,
        isHomeFavorite: .constant(false),
        isAwayFavorite: .constant(false)
    )
}

#Preview("Match Score Box - Scheduled") {
    FSMatchScoreBox(
        homeTeam: .init(
            name: "Real Madrid",
            logo: "Real",
            subInfo: nil,
            highlighted: false
        ),
        awayTeam: .init(
            name: "Osasuna",
            logo: nil,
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
        isHomeFavorite: .constant(false),
        isAwayFavorite: .constant(true)
    )
}
