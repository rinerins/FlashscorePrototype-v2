//
//  FSMatchRow.swift
//  FlashscorePrototype
//
//  Component: Match row - displays a match with teams, score, and time
//  Category: Composed
//

import SwiftUI

/// FlashScore match row component
/// Displays a single match with teams, scores, and match status
struct FSMatchRow: View {

    // MARK: - Properties
    
    // Mocked component - no real/existing MatchRowComponent designed
    // MatchRow component tbd!

    let homeTeam: String
    let homeTeamLogo: String?
    let awayTeam: String
    let awayTeamLogo: String?
    let homeScore: Int?
    let awayScore: Int?
    let time: String
    let status: String
    let isLive: Bool

    // MARK: - Initialization

    init(
        homeTeam: String,
        homeTeamLogo: String? = nil,
        awayTeam: String,
        awayTeamLogo: String? = nil,
        homeScore: Int? = nil,
        awayScore: Int? = nil,
        time: String,
        status: String,
        isLive: Bool = false
    ) {
        self.homeTeam = homeTeam
        self.homeTeamLogo = homeTeamLogo
        self.awayTeam = awayTeam
        self.awayTeamLogo = awayTeamLogo
        self.homeScore = homeScore
        self.awayScore = awayScore
        self.time = time
        self.status = status
        self.isLive = isLive
    }

    // MARK: - Body

    var body: some View {
        HStack(spacing: FSSpacing.xxs8) {
                // Time/Status
                VStack(alignment: .leading, spacing: 2) {
                    Text(time)
                        .font(.labelMRegular)
                        .foregroundColor(isLive ? .brandRed500 : .greyC500)

                    Text(status)
                        .font(.labelSRegular)
                        .foregroundColor(.greyC500)
                }
                .frame(width: 60, alignment: .leading)

                // Match info
                VStack(alignment: .leading, spacing: FSSpacing.xxxs4) {
                    // Home team
                    HStack(spacing: 8) {
                        if let logo = homeTeamLogo {
                            FSIconContainer(
                                customIcon: logo,
                                size: .s20
                            )
                        }

                        Text(homeTeam)
                            .font(.bodyMRegular)
                            .foregroundColor(.brandSlateBlack500)

                        Spacer()

                        if let homeScore = homeScore {
                            Text("\(homeScore)")
                                .font(.bodyMBold)
                                .foregroundColor(isLive ? .brandRed500 : .brandSlateBlack500)
                                .frame(width: 24, alignment: .trailing)
                        }
                    }

                    // Away team
                    HStack(spacing: 8) {
                        if let logo = awayTeamLogo {
                            FSIconContainer(
                                customIcon: logo,
                                size: .s20
                            )
                        }

                        Text(awayTeam)
                            .font(.bodyMRegular)
                            .foregroundColor(.brandSlateBlack500)

                        Spacer()

                        if let awayScore = awayScore {
                            Text("\(awayScore)")
                                .font(.bodyMBold)
                                .foregroundColor(isLive ? .brandRed500 : .brandSlateBlack500)
                                .frame(width: 24, alignment: .trailing)
                        }
                    }
                }

                // Chevron
                Image(systemName: "chevron.right")
                    .font(.system(size: 12))
                    .foregroundColor(.greyC500)
                    .frame(width: 20)
        }
        .padding(.horizontal, FSSpacing.xs16)
        .padding(.vertical, FSSpacing.xxs8)
        .background(Color.white)
    }
}

// MARK: - Preview

#Preview("Match Rows") {
    VStack(spacing: 1) {
        FSMatchRow(
            homeTeam: "Liverpool",
            homeTeamLogo: "Liverpool",
            awayTeam: "Man United",
            awayTeamLogo: "Man United",
            homeScore: 2,
            awayScore: 1,
            time: "90'",
            status: "Live",
            isLive: true
        )

        FSMatchRow(
            homeTeam: "Barcelona",
            homeTeamLogo: "Barcelona",
            awayTeam: "Real Madrid",
            awayTeamLogo: "Real",
            homeScore: 3,
            awayScore: 3,
            time: "FT",
            status: "Finished",
            isLive: false
        )

        FSMatchRow(
            homeTeam: "Arsenal",
            homeTeamLogo: "Arsenal",
            awayTeam: "Chelsea",
            awayTeamLogo: "Chelsea",
            time: "20:00",
            status: "Upcoming",
            isLive: false
        )
    }
    .background(Color.greyA200)
}
