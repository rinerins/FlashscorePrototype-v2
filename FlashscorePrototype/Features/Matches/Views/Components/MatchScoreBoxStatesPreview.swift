//
//  MatchScoreBoxStatesPreview.swift
//  FlashscorePrototype
//
//  Test overview showing FSMatchScoreBox in various states
//

import SwiftUI

/// Preview view showing various states of FSMatchScoreBox
struct MatchScoreBoxStatesPreview: View {

    // State management for favorites
    @State private var state1HomeFavorite = false
    @State private var state1AwayFavorite = false

    @State private var state2HomeFavorite = false
    @State private var state2AwayFavorite = false

    @State private var state3HomeFavorite = true
    @State private var state3AwayFavorite = false

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // State 1: Not Started Match (Dash only, no score)
                VStack(alignment: .leading, spacing: 8) {
                    Text("State 1: Not Started")
                        .font(.headingM)
                        .foregroundColor(.brandSlateBlack500)
                        .padding(.horizontal, 16)

                    notStartedMatch
                }

                // State 2: Live Match with Added Time Badge
                VStack(alignment: .leading, spacing: 8) {
                    Text("State 2: Live with Added Time")
                        .font(.headingM)
                        .foregroundColor(.brandSlateBlack500)
                        .padding(.horizontal, 16)

                    liveMatchWithAddedTime
                }

                // State 3: Live Match with Favorite
                VStack(alignment: .leading, spacing: 8) {
                    Text("State 3: Live with Favorite")
                        .font(.headingM)
                        .foregroundColor(.brandSlateBlack500)
                        .padding(.horizontal, 16)

                    liveMatchWithFavorite
                }

                Spacer()
                    .frame(height: 40)
            }
            .padding(.vertical, 20)
        }
        .background(Color.white)
    }

    // MARK: - State 1: Not Started Match

    private var notStartedMatch: some View {
        VStack(spacing: 0) {
            FSCompetitionHeader(
                flagIcon: "England",
                countryName: "England",
                competitionName: "Premier League",
                round: "Round 36"
            )
            .background(Color.greyA200)

            // Participants with dash only
            HStack(spacing: 0) {
                // Home Team
                participantContainer(
                    teamLogo: "Liverpool",
                    teamName: "LSss Lans Vemmmm",
                    isFavorite: $state1HomeFavorite,
                    alignment: .leading
                )

                // Dash only (no score)
                dashOnlyContainer
                    .frame(maxWidth: 151)

                // Away Team
                participantContainer(
                    teamLogo: "Liverpool",
                    teamName: "Chelsea",
                    isFavorite: $state1AwayFavorite,
                    alignment: .trailing
                )
            }
            .padding(.top, 12)
        }
        .padding(.bottom, 24)
        .background(Color.greyA200)
    }

    // MARK: - State 2: Live Match with Added Time

    private var liveMatchWithAddedTime: some View {
        VStack(spacing: 0) {
            FSCompetitionHeader(
                flagIcon: "England",
                countryName: "England",
                competitionName: "Premier League",
                round: "Round 36"
            )
            .background(Color.greyA200)

            // Participants with score
            HStack(spacing: 0) {
                // Home Team
                participantContainer(
                    teamLogo: "Liverpool",
                    teamName: "Liverpool",
                    isFavorite: $state2HomeFavorite,
                    alignment: .leading
                )

                // Score (Live)
                liveScoreContainer(
                    homeScore: 2,
                    awayScore: 3,
                    dateTime: "29.1.2021 15:00",
                    status: "2. poločas - 92:10'"
                )
                .frame(maxWidth: 151)

                // Away Team
                participantContainer(
                    teamLogo: "Liverpool",
                    teamName: "Chelsea",
                    isFavorite: $state2AwayFavorite,
                    alignment: .trailing
                )
            }
            .padding(.top, 12)

            // Added Time Badge - centered below teams
            HStack {
                Spacer()
                addedTimeBadge(minutes: "+19")
                Spacer()
            }
            .padding(.top, 2)

            // Info Box
            infoBox(text: "Title")
                .padding(.top, 12)
                .padding(.horizontal, 16)

        }
        .padding(.bottom, 24)
        .background(Color.greyA200)
    }

    // MARK: - State 3: Live Match with Favorite

    private var liveMatchWithFavorite: some View {
        VStack(spacing: 0) {
            FSCompetitionHeader(
                flagIcon: "England",
                countryName: "England",
                competitionName: "Premier League",
                round: "Round 36"
            )
            .background(Color.greyA200)

            // Participants with score
            HStack(spacing: 0) {
                // Home Team (Favorited)
                participantContainer(
                    teamLogo: "Liverpool",
                    teamName: "Liverpool",
                    isFavorite: $state3HomeFavorite,
                    alignment: .leading
                )

                // Score (Live)
                liveScoreContainer(
                    homeScore: 2,
                    awayScore: 3,
                    dateTime: "29.1.2021 15:00",
                    status: "2nd half - 56:10"
                )
                .frame(maxWidth: 151)

                // Away Team
                participantContainer(
                    teamLogo: "Liverpool",
                    teamName: "Chelsea",
                    isFavorite: $state3AwayFavorite,
                    alignment: .trailing
                )
            }
            .padding(.top, 12)
        }
        .padding(.bottom, 24)
        .background(Color.greyA200)
    }

    // MARK: - Helper Components

    private func participantContainer(
        teamLogo: String,
        teamName: String,
        isFavorite: Binding<Bool>,
        alignment: HorizontalAlignment
    ) -> some View {
        HStack(spacing: 0) {
            if alignment == .leading {
                // Home: star left, logo + name in VStack right
                HStack(spacing: 0) {
                    FSFavoriteButton(isActive: isFavorite)
                        .frame(width: 44)

                    VStack(spacing: 4) {
                        FSAssetContainer(
                            variant: .logo(teamLogo),
                            size: .large
                        )

                        Text(teamName)
                            .font(.captionLRegular)
                            .foregroundColor(.brandSlateBlack500)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 6)
                }
            } else {
                // Away: logo + name in VStack left, star right
                HStack(spacing: 0) {
                    VStack(spacing: 4) {
                        FSAssetContainer(
                            variant: .logo(teamLogo),
                            size: .large
                        )

                        Text(teamName)
                            .font(.captionLRegular)
                            .foregroundColor(.brandSlateBlack500)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 6)

                    FSFavoriteButton(isActive: isFavorite)
                        .frame(width: 44)
                }
            }
        }
    }

    // Dash Only Container (No Score)
    private var dashOnlyContainer: some View {
        VStack(spacing: 2) {
            // Date/Time
            Text("29.1.2021 15:00")
                .font(.labelLBold)
                .foregroundColor(.greyB500)
                .lineLimit(1)
                .frame(height: 16)

            // Dash only
            Text("-")
                .font(.scoreXL)
                .foregroundColor(.brandRed500)
                .frame(height: 40)

            // Empty status
            Text("")
                .font(.labelLBold)
                .foregroundColor(.greyB500)
                .lineLimit(1)
                .frame(height: 16)
        }
        .frame(height: 76)
    }

    // Live Score Container
    private func liveScoreContainer(
        homeScore: Int,
        awayScore: Int,
        dateTime: String,
        status: String
    ) -> some View {
        VStack(spacing: 2) {
            // Date/Time
            Text(dateTime)
                .font(.labelLBold)
                .foregroundColor(.greyB500)
                .lineLimit(1)
                .frame(height: 16)

            // Score Values
            HStack(spacing: 2) {
                Text("\(homeScore)")
                    .font(.scoreXL)
                    .foregroundColor(.brandRed500)
                    .frame(width: 54, alignment: .trailing)

                Text("-")
                    .font(.scoreXL)
                    .foregroundColor(.brandRed500)
                    .frame(width: 16, alignment: .center)

                Text("\(awayScore)")
                    .font(.scoreXL)
                    .foregroundColor(.brandRed500)
                    .frame(width: 54, alignment: .leading)
            }
            .frame(height: 40)

            // Live Status
            Text(status)
                .font(.labelLBold)
                .foregroundColor(.brandRed500)
                .lineLimit(1)
                .frame(height: 16)
        }
        .frame(height: 76)
    }

    // Added Time Badge
    private func addedTimeBadge(minutes: String) -> some View {
        HStack(spacing: 2) {
            Image(systemName: "clock.fill")
                .font(.system(size: 12))
                .foregroundColor(.brandRed500)

            Text(minutes)
                .font(.labelLBold)
                .foregroundColor(.brandRed500)
        }
        .padding(.horizontal, 4)
        .padding(.vertical, 2)
        .background(
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.brandRed50)
        )
    }

    // Info Box
    private func infoBox(text: String) -> some View {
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

// MARK: - Preview

#Preview("Match Score Box States") {
    MatchScoreBoxStatesPreview()
}
