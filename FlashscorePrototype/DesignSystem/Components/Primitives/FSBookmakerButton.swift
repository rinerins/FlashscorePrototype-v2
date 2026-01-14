//
//  FSBookmakerButton.swift
//  FlashscorePrototype
//
//  Component: Bookmaker CTA button with brand-colored background
//  Category: Primitive
//  Figma Node ID: 32994:27684 🔑 PRIMARY KEY
//  Figma Component: "Buttons/Bookmaker"
//  SwiftUI Name: FSBookmakerButton ✅ (Correct naming)
//

import SwiftUI

/// FlashScore bookmaker button component with brand-specific colors
struct FSBookmakerButton: View {

    // MARK: - Properties

    let text: String
    let bookmaker: FSBookmakerLogo.Bookmaker
    let isLive: Bool
    let fullWidth: Bool
    let action: () -> Void

    // MARK: - Button State

    enum State {
        case base
        case live
    }

    // MARK: - Constants

    private let height: CGFloat = 32
    private let cornerRadius: CGFloat = 8
    private let iconSize: CGFloat = 16

    // MARK: - Computed Properties

    private var backgroundColor: Color {
        // Live state overrides brand color
        if isLive {
            return .brandRed500  // #FF0046
        }

        // Base state uses bookmaker brand color
        switch bookmaker {
        case .bet365:
            return Color(hex: "00843D") // Green
        case .tipsport:
            return Color(hex: "177BE8") // Blue
        case .bet1xbet:
            return Color(hex: "1E3264") // Dark Blue
        case .betano:
            return Color(hex: "1E3264") // Dark Blue
        case .betAtHome:
            return Color(hex: "E30613") // Red
        case .betclick:
            return Color(hex: "FF9900") // Orange
        case .betFred:
            return Color(hex: "ED1C24") // Red
        case .betMGM:
            return Color(hex: "B8860B") // Gold
        case .betsafe:
            return Color(hex: "00A859") // Green
        case .betway:
            return Color(hex: "000000") // Black
        case .bwin:
            return Color(hex: "FFED00") // Yellow
        case .chance:
            return Color(hex: "E30613") // Red
        case .eurobet:
            return Color(hex: "009640") // Green
        case .fortuna:
            return Color(hex: "E30613") // Red
        case .francepari:
            return Color(hex: "0055A4") // Blue
        case .interwetten:
            return Color(hex: "E30613") // Red
        case .ladbrokers:
            return Color(hex: "E30613") // Red
        case .midnite:
            return Color(hex: "1E3264") // Dark Blue
        case .nordicbet:
            return Color(hex: "009640") // Green
        case .oddset:
            return Color(hex: "E30613") // Red
        case .planetwins:
            return Color(hex: "FF6600") // Orange
        case .synottip:
            return Color(hex: "00843D") // Green
        case .unibet:
            return Color(hex: "007A3D") // Green
        }
    }

    // Text color based on background brightness
    private var textColor: Color {
        // Live state always uses white text
        if isLive {
            return .white
        }

        // Lighter backgrounds need dark text, darker backgrounds need white text
        switch bookmaker {
        case .bwin:
            return .brandSlateBlack500
        default:
            return .white
        }
    }

    // MARK: - Initialization

    init(
        text: String = "BET NOW",
        bookmaker: FSBookmakerLogo.Bookmaker = .bet365,
        isLive: Bool = false,
        fullWidth: Bool = false,
        action: @escaping () -> Void = {}
    ) {
        self.text = text
        self.bookmaker = bookmaker
        self.isLive = isLive
        self.fullWidth = fullWidth
        self.action = action
    }

    // MARK: - Body

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Text(text.uppercased())
                    .font(.labelLBold)  // 12pt bold
                    .foregroundColor(textColor)
                    .lineLimit(1)

                Image(systemName: "chevron.right")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(textColor)
                    .frame(width: iconSize, height: iconSize)
            }
            .padding(.horizontal, 12)
            .frame(height: height)
            .frame(minWidth: height)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview

#Preview("Bookmaker Button - States") {
    VStack(alignment: .leading, spacing: 24) {
        VStack(alignment: .leading, spacing: 12) {
            Text("Base State")
                .font(.headline)

            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Bet365")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 80, alignment: .leading)

                    FSBookmakerButton(
                        text: "Bet Now",
                        bookmaker: .bet365,
                        isLive: false
                    )
                }

                HStack {
                    Text("Tipsport")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 80, alignment: .leading)

                    FSBookmakerButton(
                        text: "Vsadit",
                        bookmaker: .tipsport,
                        isLive: false
                    )
                }

                HStack {
                    Text("Betway")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 80, alignment: .leading)

                    FSBookmakerButton(
                        text: "Place Bet",
                        bookmaker: .betway,
                        isLive: false
                    )
                }
            }
        }

        Divider()

        VStack(alignment: .leading, spacing: 12) {
            Text("Live State (Red Background)")
                .font(.headline)

            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Bet365")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 80, alignment: .leading)

                    FSBookmakerButton(
                        text: "Bet Live",
                        bookmaker: .bet365,
                        isLive: true
                    )
                }

                HStack {
                    Text("Tipsport")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 80, alignment: .leading)

                    FSBookmakerButton(
                        text: "Bet Live",
                        bookmaker: .tipsport,
                        isLive: true
                    )
                }

                HStack {
                    Text("Bwin")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 80, alignment: .leading)

                    FSBookmakerButton(
                        text: "Bet Live",
                        bookmaker: .bwin,
                        isLive: true
                    )
                }

                HStack {
                    Text("Unibet")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 80, alignment: .leading)

                    FSBookmakerButton(
                        text: "Bet Live",
                        bookmaker: .unibet,
                        isLive: true
                    )
                }
            }
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Bookmaker Button - All Brands") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            Text("All Bookmaker Brand Colors")
                .font(.headline)

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ForEach(FSBookmakerLogo.Bookmaker.allCases, id: \.self) { bookmaker in
                    VStack(spacing: 8) {
                        Text(bookmaker.rawValue)
                            .font(.caption2)
                            .foregroundColor(.secondary)

                        FSBookmakerButton(
                            text: "Bet",
                            bookmaker: bookmaker
                        )
                    }
                }
            }
        }
        .padding()
    }
    .background(Color(.systemBackground))
}

#Preview("Bookmaker Button - In Odds Context") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Manchester United vs Liverpool")
            .font(.headline)

        Text("Best Odds from Bet365")
            .font(.subheadline)
            .foregroundColor(.secondary)

        VStack(spacing: 12) {
            // Odds row
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("1X2")
                        .font(.caption2)
                        .foregroundColor(.secondary)

                    HStack(spacing: 8) {
                        FSOddsContainer(
                            value: "2.10",
                            type: .preferred,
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
                            type: .preMatch,
                            showIndicator: true,
                            indicatorDirection: .down
                        )
                    }
                }

                Spacer()
            }

            Divider()

            // CTA button
            HStack {
                FSBookmakerLogo(bookmaker: .bet365)

                Spacer()

                FSBookmakerButton(
                    text: "Bet Now",
                    bookmaker: .bet365
                ) {
                    print("Opening Bet365 betting page")
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)

        // Live betting example
        Text("LIVE Match")
            .font(.headline)
            .foregroundColor(.brandRed500)

        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("1X2 - LIVE")
                        .font(.caption2)
                        .foregroundColor(.brandRed500)

                    HStack(spacing: 8) {
                        FSOddsContainer(
                            value: "1.95",
                            type: .live,
                            showIndicator: true,
                            indicatorDirection: .down
                        )

                        FSOddsContainer(
                            value: "3.80",
                            type: .live,
                            showIndicator: true,
                            indicatorDirection: .up
                        )

                        FSOddsContainer(
                            value: "3.20",
                            type: .live,
                            showIndicator: false
                        )
                    }
                }

                Spacer()
            }

            Divider()

            HStack {
                FSBookmakerLogo(bookmaker: .tipsport)

                Spacer()

                FSBookmakerButton(
                    text: "Bet Live",
                    bookmaker: .tipsport,
                    isLive: true
                ) {
                    print("Opening live betting page")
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

#Preview("Bookmaker Button - Comparison Table") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Odds Comparison")
            .font(.headline)

        VStack(spacing: 12) {
            // Header
            HStack {
                Text("Bookmaker")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .frame(width: 80, alignment: .leading)

                HStack(spacing: 8) {
                    Text("1")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 64)

                    Text("X")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 64)

                    Text("2")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(width: 64)
                }
            }

            Divider()

            // Bet365
            HStack {
                FSBookmakerLogo(bookmaker: .bet365)

                Spacer()

                HStack(spacing: 8) {
                    FSOddsContainer(value: "2.10", type: .preferred, showIndicator: false)
                    FSOddsContainer(value: "3.40", type: .preMatch, showIndicator: false)
                    FSOddsContainer(value: "2.85", type: .preMatch, showIndicator: false)
                }

                FSBookmakerButton(text: "Bet", bookmaker: .bet365)
            }

            Divider()

            // Tipsport
            HStack {
                FSBookmakerLogo(bookmaker: .tipsport)

                Spacer()

                HStack(spacing: 8) {
                    FSOddsContainer(value: "2.05", type: .preMatch, showIndicator: false)
                    FSOddsContainer(value: "3.50", type: .preferred, showIndicator: false)
                    FSOddsContainer(value: "2.90", type: .preMatch, showIndicator: false)
                }

                FSBookmakerButton(text: "Bet", bookmaker: .tipsport)
            }

            Divider()

            // Betway
            HStack {
                FSBookmakerLogo(bookmaker: .betway)

                Spacer()

                HStack(spacing: 8) {
                    FSOddsContainer(value: "2.15", type: .preMatch, showIndicator: false)
                    FSOddsContainer(value: "3.30", type: .preMatch, showIndicator: false)
                    FSOddsContainer(value: "2.80", type: .preferred, showIndicator: false)
                }

                FSBookmakerButton(text: "Bet", bookmaker: .betway)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
