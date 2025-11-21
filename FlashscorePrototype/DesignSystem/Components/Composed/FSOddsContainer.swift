//
//  FSOddsContainer.swift
//  FlashscorePrototype
//
//  Component: Odds container for displaying betting odds with optional indicators
//  Category: Composed
//

import SwiftUI

/// FlashScore odds container component for displaying odds values
struct FSOddsContainer: View {

    // MARK: - Properties

    let value: String
    let type: OddsType
    let showIndicator: Bool
    let indicatorDirection: FSOddsIndicator.Direction?

    // MARK: - Odds Type

    enum OddsType {
        case preMatch       // Default with border
        case live           // Red text for live odds
        case preferred      // Blue background highlight
        case winning        // Gold background for winning bet
        case postMatch      // No indicator, just value
        case text           // Plain text, no border
        case textLarge      // Plain text for larger labels

        var backgroundColor: Color {
            switch self {
            case .preferred:
                return .blue50
            case .winning:
                return .gold500
            default:
                return .clear
            }
        }

        var borderColor: Color? {
            switch self {
            case .preMatch, .live, .postMatch, .preferred:
                return .greyA500
            default:
                return nil
            }
        }

        var textColor: Color {
            switch self {
            case .live:
                return .brandRed500
            case .text, .textLarge:
                return .brandSlateBlack500
            default:
                return .brandSlateBlack500
            }
        }

        var font: Font {
            switch self {
            case .text, .textLarge:
                return .captionMRegular  // 14pt regular
            default:
                return .captionMBold     // 14pt bold
            }
        }

        var shouldShowIndicator: Bool {
            switch self {
            case .postMatch, .text, .textLarge:
                return false
            default:
                return true
            }
        }
    }

    // MARK: - Initialization

    init(
        value: String = "1.44",
        type: OddsType = .preMatch,
        showIndicator: Bool = true,
        indicatorDirection: FSOddsIndicator.Direction? = .up
    ) {
        self.value = value
        self.type = type
        self.showIndicator = showIndicator
        self.indicatorDirection = indicatorDirection
    }

    // MARK: - Body

    var body: some View {
        HStack(spacing: 0) {
            // Leading container for indicator
            if type.shouldShowIndicator {
                HStack {
                    if showIndicator, let direction = indicatorDirection {
                        FSOddsIndicator(direction: direction)
                    }
                }
                .frame(minWidth: 16, maxWidth: 24)
            }

            // Odds value
            Text(value)
                .font(type.font)
                .foregroundColor(type.textColor)
                .lineLimit(1)
                .frame(minWidth: type == .textLarge ? 100 : (type == .text ? 40 : 44), alignment: .trailing)
                .padding(.trailing, type == .text || type == .textLarge ? 0 : 4)
        }
        .frame(height: 32)
        .frame(minWidth: type == .textLarge ? 100 : (type == .text ? 42 : 64), maxWidth: type == .textLarge ? 100 : (type == .text ? 42 : 90))
        .background(type.backgroundColor)
        .overlay(
            Group {
                if let borderColor = type.borderColor {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(borderColor, lineWidth: 1)
                }
            }
        )
        .cornerRadius(8)
    }
}

// MARK: - Preview

#Preview("Odds Container - All Types") {
    VStack(alignment: .leading, spacing: 16) {
        VStack(alignment: .leading, spacing: 8) {
            Text("Pre-match")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsContainer(
                value: "1.44",
                type: .preMatch,
                showIndicator: true,
                indicatorDirection: .up
            )
        }

        VStack(alignment: .leading, spacing: 8) {
            Text("Live")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsContainer(
                value: "1.44",
                type: .live,
                showIndicator: true,
                indicatorDirection: .up
            )
        }

        VStack(alignment: .leading, spacing: 8) {
            Text("Preferred")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsContainer(
                value: "1.44",
                type: .preferred,
                showIndicator: true,
                indicatorDirection: .up
            )
        }

        VStack(alignment: .leading, spacing: 8) {
            Text("Winning")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsContainer(
                value: "1.44",
                type: .winning,
                showIndicator: true,
                indicatorDirection: .up
            )
        }

        VStack(alignment: .leading, spacing: 8) {
            Text("Post-match")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsContainer(
                value: "1.44",
                type: .postMatch,
                showIndicator: false
            )
        }

        VStack(alignment: .leading, spacing: 8) {
            Text("Text")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsContainer(
                value: "1.44",
                type: .text,
                showIndicator: false
            )
        }

        VStack(alignment: .leading, spacing: 8) {
            Text("Text Large")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsContainer(
                value: "Winner",
                type: .textLarge,
                showIndicator: false
            )
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Odds Container - Match Odds (1X2)") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Manchester United vs Liverpool")
            .font(.headline)

        HStack(spacing: 8) {
            VStack(spacing: 4) {
                Text("1")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "2.10",
                    type: .preMatch,
                    showIndicator: true,
                    indicatorDirection: .up
                )
            }

            VStack(spacing: 4) {
                Text("X")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "3.40",
                    type: .preMatch,
                    showIndicator: false
                )
            }

            VStack(spacing: 4) {
                Text("2")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "2.85",
                    type: .preMatch,
                    showIndicator: true,
                    indicatorDirection: .down
                )
            }
        }

        Divider()

        Text("Live Match")
            .font(.headline)

        HStack(spacing: 8) {
            VStack(spacing: 4) {
                Text("1")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "1.95",
                    type: .live,
                    showIndicator: true,
                    indicatorDirection: .down
                )
            }

            VStack(spacing: 4) {
                Text("X")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "3.80",
                    type: .live,
                    showIndicator: true,
                    indicatorDirection: .up
                )
            }

            VStack(spacing: 4) {
                Text("2")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "3.20",
                    type: .live,
                    showIndicator: false
                )
            }
        }

        Divider()

        Text("With Winning Bet")
            .font(.headline)

        HStack(spacing: 8) {
            VStack(spacing: 4) {
                Text("1")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "2.10",
                    type: .winning,
                    showIndicator: false
                )
            }

            VStack(spacing: 4) {
                Text("X")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "3.40",
                    type: .preferred,
                    showIndicator: false
                )
            }

            VStack(spacing: 4) {
                Text("2")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                FSOddsContainer(
                    value: "2.85",
                    type: .preMatch,
                    showIndicator: false
                )
            }
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Container - Asian Handicap") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Asian Handicap")
            .font(.headline)

        // Handicap row
        HStack(spacing: 8) {
            FSOddsContainer(
                value: "+0.5",
                type: .text,
                showIndicator: false
            )

            FSOddsContainer(
                value: "1.85",
                type: .preMatch,
                showIndicator: true,
                indicatorDirection: .up
            )

            FSOddsContainer(
                value: "2.05",
                type: .preMatch,
                showIndicator: true,
                indicatorDirection: .down
            )
        }

        HStack(spacing: 8) {
            FSOddsContainer(
                value: "-0.5",
                type: .text,
                showIndicator: false
            )

            FSOddsContainer(
                value: "1.95",
                type: .preMatch,
                showIndicator: false
            )

            FSOddsContainer(
                value: "1.95",
                type: .preMatch,
                showIndicator: false
            )
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Container - Outright Winner") {
    VStack(alignment: .leading, spacing: 12) {
        Text("Premier League Winner")
            .font(.headline)

        ForEach(["Manchester City", "Arsenal", "Liverpool"], id: \.self) { team in
            HStack(spacing: 8) {
                FSOddsContainer(
                    value: team,
                    type: .textLarge,
                    showIndicator: false
                )
                .frame(maxWidth: .infinity, alignment: .leading)

                FSOddsContainer(
                    value: team == "Manchester City" ? "2.50" : (team == "Arsenal" ? "3.20" : "4.50"),
                    type: .preMatch,
                    showIndicator: team == "Arsenal",
                    indicatorDirection: .up
                )
            }
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
