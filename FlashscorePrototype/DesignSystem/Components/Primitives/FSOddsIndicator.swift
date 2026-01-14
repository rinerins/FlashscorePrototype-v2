//
//  FSOddsIndicator.swift
//  FlashscorePrototype
//
//  Component: Odds indicator arrow for showing odds changes
//  Category: Primitive
//  Figma Node ID: 36205:18297 🔑 PRIMARY KEY
//  Figma Component: "Indicators/Odds"
//  SwiftUI Name: FSOddsIndicator ✅ (Correct naming)
//

import SwiftUI

/// FlashScore odds indicator component for showing odds movement
struct FSOddsIndicator: View {

    // MARK: - Properties

    let direction: Direction

    // MARK: - Direction

    enum Direction {
        case up     // Green arrow pointing up (odds increased)
        case down   // Red arrow pointing down (odds decreased)

        var color: Color {
            switch self {
            case .up:
                return .green700  // #1AB546
            case .down:
                return .red500    // #DC0000
            }
        }

        var iconName: String {
            switch self {
            case .up:
                return "arrow.up"
            case .down:
                return "arrow.down"
            }
        }
    }

    // MARK: - Constants

    private let size: CGFloat = 12

    // MARK: - Initialization

    init(direction: Direction) {
        self.direction = direction
    }

    // MARK: - Body

    var body: some View {
        Image(systemName: direction.iconName)
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(direction.color)
            .frame(width: size, height: size)
    }
}

// MARK: - Preview

#Preview("Odds Indicator - States") {
    VStack(spacing: 32) {
        VStack(spacing: 8) {
            Text("Odds Up")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsIndicator(direction: .up)
        }

        VStack(spacing: 8) {
            Text("Odds Down")
                .font(.caption)
                .foregroundColor(.secondary)

            FSOddsIndicator(direction: .down)
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Odds Indicator - With Odds Values") {
    VStack(alignment: .leading, spacing: 16) {
        // Example: Odds display with indicator
        HStack(spacing: 4) {
            Text("2.50")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.gold500)

            FSOddsIndicator(direction: .up)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(.systemGray6))
        .cornerRadius(6)

        HStack(spacing: 4) {
            Text("1.85")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.gold500)

            FSOddsIndicator(direction: .down)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(.systemGray6))
        .cornerRadius(6)

        // Without indicator (no change)
        Text("3.20")
            .font(.system(size: 14, weight: .semibold))
            .foregroundColor(.gold500)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemGray6))
            .cornerRadius(6)
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Indicator - Match Odds Context") {
    VStack(alignment: .leading, spacing: 12) {
        Text("Match Odds")
            .font(.headline)

        // Three-way odds display
        HStack(spacing: 12) {
            // Home win
            VStack(spacing: 4) {
                Text("1")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                HStack(spacing: 4) {
                    Text("2.10")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.gold500)

                    FSOddsIndicator(direction: .up)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(Color(.systemGray6))
            .cornerRadius(6)

            // Draw
            VStack(spacing: 4) {
                Text("X")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                HStack(spacing: 4) {
                    Text("3.40")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.gold500)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(Color(.systemGray6))
            .cornerRadius(6)

            // Away win
            VStack(spacing: 4) {
                Text("2")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                HStack(spacing: 4) {
                    Text("2.85")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.gold500)

                    FSOddsIndicator(direction: .down)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(Color(.systemGray6))
            .cornerRadius(6)
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

#Preview("Odds Indicator - Odds Comparison Table") {
    VStack(alignment: .leading, spacing: 8) {
        Text("Bookmaker Odds Comparison")
            .font(.headline)
            .padding(.bottom, 4)

        // Header
        HStack {
            Text("Bookmaker")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)

            Text("Home")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 60)

            Text("Draw")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 60)

            Text("Away")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 60)
        }

        Divider()

        // Bookmaker 1
        HStack {
            Text("Bet365")
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 4) {
                Text("2.10")
                    .font(.caption)
                    .foregroundColor(.gold500)
                FSOddsIndicator(direction: .up)
            }
            .frame(width: 60)

            Text("3.40")
                .font(.caption)
                .foregroundColor(.gold500)
                .frame(width: 60)

            HStack(spacing: 4) {
                Text("2.85")
                    .font(.caption)
                    .foregroundColor(.gold500)
                FSOddsIndicator(direction: .down)
            }
            .frame(width: 60)
        }

        Divider()

        // Bookmaker 2
        HStack {
            Text("William Hill")
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)

            Text("2.05")
                .font(.caption)
                .foregroundColor(.gold500)
                .frame(width: 60)

            HStack(spacing: 4) {
                Text("3.50")
                    .font(.caption)
                    .foregroundColor(.gold500)
                FSOddsIndicator(direction: .up)
            }
            .frame(width: 60)

            HStack(spacing: 4) {
                Text("2.90")
                    .font(.caption)
                    .foregroundColor(.gold500)
                FSOddsIndicator(direction: .down)
            }
            .frame(width: 60)
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
