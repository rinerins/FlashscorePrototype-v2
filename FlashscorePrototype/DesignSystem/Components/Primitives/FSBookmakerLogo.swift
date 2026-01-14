//
//  FSBookmakerLogo.swift
//  FlashscorePrototype
//
//  Component: Bookmaker logo container with standardized sizing
//  Category: Primitive
//  Figma Node ID: 36205:18396 🔑 PRIMARY KEY
//  Figma Component: "Logos/Bookmaker"
//  SwiftUI Name: FSBookmakerLogo ✅ (Correct naming)
//

import SwiftUI

/// FlashScore bookmaker logo component for displaying betting provider logos
struct FSBookmakerLogo: View {

    // MARK: - Properties

    let bookmaker: Bookmaker

    // MARK: - Bookmaker Enum

    enum Bookmaker: String, CaseIterable {
        case bet365 = "Bet365"
        case tipsport = "Tipsport"
        case bet1xbet = "1Xbet"
        case betano = "Betano"
        case betAtHome = "BetAtHome"
        case betclick = "Betclick"
        case betFred = "BetFred"
        case betMGM = "BetMGM"
        case betsafe = "Betsafe"
        case betway = "Betway"
        case bwin = "Bwin"
        case chance = "Chance"
        case eurobet = "Eurobet"
        case fortuna = "Fortuna"
        case francepari = "Francepari"
        case interwetten = "Interwetten"
        case ladbrokers = "Ladbrokers"
        case midnite = "Midnite"
        case nordicbet = "Nordicbet"
        case oddset = "Oddset"
        case planetwins = "planetwins"
        case synottip = "Synottip"
        case unibet = "Unibet"

        var assetName: String {
            return "Bookmaker=\(self.rawValue)"
        }
    }

    // MARK: - Constants

    private let width: CGFloat = 75
    private let height: CGFloat = 32
    private let cornerRadius: CGFloat = 8

    // MARK: - Initialization

    init(bookmaker: Bookmaker) {
        self.bookmaker = bookmaker
    }

    // MARK: - Body

    var body: some View {
        Image(bookmaker.assetName)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: width, height: height)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .clipped()
    }
}

// MARK: - Preview

#Preview("Bookmaker Logo - Popular") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Popular Bookmakers")
            .font(.headline)

        VStack(spacing: 12) {
            FSBookmakerLogo(bookmaker: .bet365)
            FSBookmakerLogo(bookmaker: .tipsport)
            FSBookmakerLogo(bookmaker: .betway)
            FSBookmakerLogo(bookmaker: .bwin)
            FSBookmakerLogo(bookmaker: .unibet)
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Bookmaker Logo - All Available") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            Text("All Bookmakers")
                .font(.headline)

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ForEach(FSBookmakerLogo.Bookmaker.allCases, id: \.self) { bookmaker in
                    VStack(spacing: 4) {
                        FSBookmakerLogo(bookmaker: bookmaker)

                        Text(bookmaker.rawValue)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding()
    }
    .background(Color(.systemBackground))
}

#Preview("Bookmaker Logo - In Odds Row") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Odds Comparison")
            .font(.headline)

        // Odds row with bookmaker logo
        VStack(spacing: 12) {
            HStack {
                FSBookmakerLogo(bookmaker: .bet365)

                Spacer()

                HStack(spacing: 8) {
                    Text("2.10")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)

                    Text("3.40")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)

                    Text("2.85")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)

            HStack {
                FSBookmakerLogo(bookmaker: .tipsport)

                Spacer()

                HStack(spacing: 8) {
                    Text("2.05")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)

                    Text("3.50")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)

                    Text("2.90")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)

            HStack {
                FSBookmakerLogo(bookmaker: .betway)

                Spacer()

                HStack(spacing: 8) {
                    Text("2.15")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)

                    Text("3.30")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)

                    Text("2.80")
                        .font(.captionMBold)
                        .foregroundColor(.gold500)
                        .frame(width: 50)
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

#Preview("Bookmaker Logo - With Odds Containers") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Manchester United vs Liverpool")
            .font(.headline)

        Text("Best Odds")
            .font(.subheadline)
            .foregroundColor(.secondary)

        VStack(spacing: 12) {
            HStack {
                FSBookmakerLogo(bookmaker: .bet365)
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 8) {
                    FSOddsContainer(
                        value: "2.10",
                        type: .preMatch,
                        showIndicator: true,
                        indicatorDirection: .up
                    )

                    FSOddsContainer(
                        value: "3.40",
                        type: .preMatch,
                        showIndicator: false
                    )

                    FSOddsContainer(
                        value: "2.85",
                        type: .preferred,
                        showIndicator: true,
                        indicatorDirection: .down
                    )
                }
            }

            Divider()

            HStack {
                FSBookmakerLogo(bookmaker: .tipsport)
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 8) {
                    FSOddsContainer(
                        value: "2.05",
                        type: .preMatch,
                        showIndicator: false
                    )

                    FSOddsContainer(
                        value: "3.50",
                        type: .preferred,
                        showIndicator: true,
                        indicatorDirection: .up
                    )

                    FSOddsContainer(
                        value: "2.90",
                        type: .preMatch,
                        showIndicator: true,
                        indicatorDirection: .down
                    )
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
