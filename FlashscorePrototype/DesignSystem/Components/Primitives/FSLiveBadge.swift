//
//  FSLiveBadge.swift
//  FlashscorePrototype
//
//  Component: Live indicator badge for headers and sections
//  Category: Primitive
//  Figma Node ID: 14178:659 🔑 PRIMARY KEY
//  Figma Component: "Badges/Live"
//  SwiftUI Name: FSLiveBadge ✅ (Correct naming)
//

import SwiftUI

/// FlashScore live badge component for indicating live content
struct FSLiveBadge: View {

    // MARK: - Constants

    private let backgroundColor: Color = .brandRed500  // #FF0046
    private let textColor: Color = .white
    private let padding: CGFloat = 2
    private let cornerRadius: CGFloat = 4

    // MARK: - Body

    var body: some View {
        Text("LIVE")
            .font(.labelMBold)  // 10pt bold
            .foregroundColor(textColor)
            .textCase(.uppercase)
            .padding(padding)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
    }
}

// MARK: - Preview

#Preview("Live Badge - Basic") {
    VStack(spacing: 24) {
        FSLiveBadge()

        HStack {
            Text("Sample text with")
            FSLiveBadge()
            Text("badge")
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Live Badge - In Headers") {
    VStack(alignment: .leading, spacing: 24) {
        // Section header
        HStack(spacing: 8) {
            Text("Matches")
                .font(.headline)

            FSLiveBadge()
        }

        Divider()

        // Table header
        HStack {
            HStack(spacing: 6) {
                Text("FOOTBALL")
                    .font(.caption)
                    .foregroundColor(.secondary)

                FSLiveBadge()
            }

            Spacer()

            Text("Score")
                .font(.caption)
                .foregroundColor(.secondary)
        }

        Divider()

        // Match card header
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                Text("Premier League")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                FSLiveBadge()
            }

            Text("Manchester United vs Liverpool")
                .font(.body)
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Live Badge - Match List") {
    VStack(alignment: .leading, spacing: 16) {
        // Live matches header
        HStack {
            Text("Live Matches")
                .font(.title2)
                .fontWeight(.bold)

            FSLiveBadge()
        }

        VStack(spacing: 12) {
            // Match row 1
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Text("Premier League")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        FSLiveBadge()
                    }

                    HStack(spacing: 8) {
                        Text("Man Utd")
                        Text("2")
                            .fontWeight(.bold)
                    }

                    HStack(spacing: 8) {
                        Text("Liverpool")
                        Text("2")
                            .fontWeight(.bold)
                    }
                }

                Spacer()

                Text("65'")
                    .font(.headline)
                    .foregroundColor(.brandRed500)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)

            // Match row 2
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Text("La Liga")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        FSLiveBadge()
                    }

                    HStack(spacing: 8) {
                        Text("Barcelona")
                        Text("1")
                            .fontWeight(.bold)
                    }

                    HStack(spacing: 8) {
                        Text("Real Madrid")
                        Text("0")
                            .fontWeight(.bold)
                    }
                }

                Spacer()

                Text("42'")
                    .font(.headline)
                    .foregroundColor(.brandRed500)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

#Preview("Live Badge - Odds Context") {
    VStack(alignment: .leading, spacing: 16) {
        // Live odds header
        HStack(spacing: 8) {
            Text("Best Live Odds")
                .font(.headline)

            FSLiveBadge()
        }

        VStack(spacing: 12) {
            // Match info
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Manchester United vs Liverpool")
                        .font(.subheadline)
                        .fontWeight(.semibold)

                    HStack(spacing: 6) {
                        Text("Premier League")
                            .font(.caption2)
                            .foregroundColor(.secondary)

                        FSLiveBadge()

                        Text("68'")
                            .font(.caption2)
                            .foregroundColor(.brandRed500)
                            .fontWeight(.bold)
                    }
                }

                Spacer()
            }

            Divider()

            // Live odds
            HStack {
                FSBookmakerLogo(bookmaker: .bet365)

                Spacer()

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

                FSBookmakerButton(
                    text: "Bet Live",
                    bookmaker: .bet365,
                    isLive: true
                )
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

#Preview("Live Badge - Tab Header") {
    VStack(spacing: 0) {
        // Tab-style header with live badge
        HStack(spacing: 0) {
            // Live tab (active)
            HStack(spacing: 6) {
                Text("Live")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                FSLiveBadge()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.blue50)
            .overlay(
                Rectangle()
                    .fill(Color.blue500)
                    .frame(height: 2),
                alignment: .bottom
            )

            // Other tabs
            Text("Upcoming")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)

            Text("Finished")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)

            Spacer()
        }
        .background(Color(.systemGray6))

        // Content
        VStack(alignment: .leading, spacing: 12) {
            Text("Live matches content...")
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
    .background(Color(.systemBackground))
}
