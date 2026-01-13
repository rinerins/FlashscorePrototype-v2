//
//  FSCompetitionHeader.swift
//  FlashscorePrototype
//
//  Component: Competition header for match detail
//  Category: Composed
//  Figma Node ID: 4188:111096 🔑 PRIMARY KEY
//  Figma Component: "Headers/Competition"
//  SwiftUI Name: FSCompetitionHeader ✅ (Correct naming - matches FSHeadersCompetition)
//

import SwiftUI

/// Competition header component for match detail
/// Displays flag icon, competition name with round, and chevron for navigation
struct FSCompetitionHeader: View {
    // MARK: - Properties

    /// Flag icon name from Assets/Flags (e.g., "England", "Spain", "uefa")
    let flagIcon: String
    let countryName: String
    let competitionName: String
    let round: String?
    let onTap: () -> Void

    // MARK: - Initialization

    /// Creates a competition header
    /// - Parameters:
    ///   - flagIcon: Flag asset name from Assets/Flags (e.g., "England", "Spain", "uefa")
    ///   - countryName: Country or region name (will be uppercased)
    ///   - competitionName: Competition name (will be uppercased)
    ///   - round: Optional round information (e.g., "ROUND 36")
    ///   - onTap: Action to perform when tapped
    init(
        flagIcon: String,
        countryName: String,
        competitionName: String,
        round: String? = nil,
        onTap: @escaping () -> Void = {}
    ) {
        self.flagIcon = flagIcon
        self.countryName = countryName
        self.competitionName = competitionName
        self.round = round
        self.onTap = onTap
    }

    // MARK: - Body

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: FSSpacing.xxs8) {
                // Flag icon - using FSIconContainer for standardized sizing
                FSIconContainer(
                    flag: flagIcon,
                    size: .m24,
                    shape: .none
                )

                // Competition text
                Text(competitionText)
                    .font(.labelLBold)
                    .foregroundColor(.greyC500)
                    .lineLimit(1)
                    .textCase(.uppercase)

                Spacer()

                // Chevron icon - using FSIconContainer for standardized sizing
                FSIconContainer(
                    sfSymbol: "chevron.right",
                    size: .xs12,
                    color: .greyA500
                )
            }
            .padding(.horizontal, FSSpacing.xs16)
            .padding(.vertical, FSSpacing.xxs8)
            .background(Color.greyA200)
        }
        .buttonStyle(PlainButtonStyle())
    }

    // MARK: - Computed Properties

    private var competitionText: String {
        var text = "\(countryName): \(competitionName)"
        if let round = round {
            text += " - \(round)"
        }
        return text
    }
}

// MARK: - Preview

#Preview("Competition Header") {
    VStack(spacing: 0) {
        FSCompetitionHeader(
            flagIcon: "England",
            countryName: "ENGLAND",
            competitionName: "PREMIER LEAGUE",
            round: "ROUND 36"
        )

        FSCompetitionHeader(
            flagIcon: "Spain",
            countryName: "SPAIN",
            competitionName: "LALIGA",
            round: nil
        )

        FSCompetitionHeader(
            flagIcon: "uefa",
            countryName: "EUROPE",
            competitionName: "CHAMPIONS LEAGUE",
            round: "QUARTER-FINALS"
        )
    }
    .previewLayout(.sizeThatFits)
}
