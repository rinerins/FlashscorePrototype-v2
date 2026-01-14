//
//  FSMatchPrediction.swift
//  FlashscorePrototype
//
//  Component: Match Prediction widget (AI-powered predictions)
//  Category: Widget
//  Figma Node ID: 54159:17697 🔑 PRIMARY KEY
//  Figma Component: "Match/Prediction"
//  SwiftUI Name: FSMatchPrediction ✅ (Correct naming)
//

import SwiftUI

/// Match prediction widget displaying predicted goals and match insights
/// Shows AI-powered predictions for scheduled matches
struct FSMatchPrediction: View {

    // MARK: - Predicted Goals Model

    struct PredictedGoals {
        let homeValue: Double
        let awayValue: Double
        let homeTeamLogo: String
        let awayTeamLogo: String

        /// Percentage for home team bar (0.0 to 1.0)
        var homePercentage: Double {
            let total = homeValue + awayValue
            return total > 0 ? homeValue / total : 0.5
        }

        /// Percentage for away team bar (0.0 to 1.0)
        var awayPercentage: Double {
            let total = homeValue + awayValue
            return total > 0 ? awayValue / total : 0.5
        }
    }

    // MARK: - Properties

    let predictedGoals: PredictedGoals
    let insights: FSMatchInsight
    let showInfoIcon: Bool
    let showAdvertisement: Bool

    // MARK: - Initialization

    init(
        predictedGoals: PredictedGoals,
        insights: FSMatchInsight,
        showInfoIcon: Bool = true,
        showAdvertisement: Bool = true
    ) {
        self.predictedGoals = predictedGoals
        self.insights = insights
        self.showInfoIcon = showInfoIcon
        self.showAdvertisement = showAdvertisement
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            HeadersListMain(
                title: "Match Prediction",
                showInfoIcon: true,
                trailingLabel: "Advertisement",
                showBottomDivider: true
            )

            // Content
            VStack(spacing: 8) {
                // Predicted Goals Section
                PredictedGoalsView(predictedGoals: predictedGoals)

                // Insights Section
                insights
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.white)
        }
    }
}

// MARK: - Header View

private struct HeaderView: View {
    let showInfoIcon: Bool
    let showAdvertisement: Bool

    var body: some View {
        HStack(spacing: 6) {
            // AI Icon
            FSIconContainer(
                customIcon: "ai-prediction",
                size: .s14
            )

            // Title
            Text("Match Prediction")
                .font(.headingL)
                .foregroundColor(Color.brandSlateBlack500)

            // Info Icon
            if showInfoIcon {
                FSIconContainer(
                    sfSymbol: "info.circle",
                    size: .s14,
                    color: Color.greyB500
                )
            }

            Spacer()

            // Advertisement Label
            if showAdvertisement {
                Text("Advertisement")
                    .font(.overline6Reg)
                    .foregroundColor(Color.greyB500)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 16)
        .padding(.bottom, 8)
        .background(Color.white)
        .overlay(
            Rectangle()
                .fill(Color.greyA200)
                .frame(height: 1),
            alignment: .bottom
        )
    }
}

// MARK: - Predicted Goals View

private struct PredictedGoalsView: View {
    let predictedGoals: FSMatchPrediction.PredictedGoals

    var body: some View {
        VStack(spacing: 8) {
            // Top Row: Team logos and values
            HStack(alignment: .bottom) {
                // Home Team
                HStack(spacing: 4) {
                    FSIconContainer(
                        customIcon: predictedGoals.homeTeamLogo,
                        size: .s20
                    )

                    Text(String(format: "%.1f", predictedGoals.homeValue))
                        .font(.caption2Bold)
                        .foregroundColor(Color.brandSlateBlack500)
                }

                Spacer()

                // Label
                Text("Predicted Goals")
                    .font(.caption2Bold)
                    .foregroundColor(Color.brandSlateBlack500)

                Spacer()

                // Away Team
                HStack(spacing: 4) {
                    Text(String(format: "%.1f", predictedGoals.awayValue))
                        .font(.caption2Bold)
                        .foregroundColor(Color.brandSlateBlack500)

                    FSIconContainer(
                        customIcon: predictedGoals.awayTeamLogo,
                        size: .s20
                    )
                }
            }

            // Bar Chart
            HStack(spacing: 3) {
                // Home bar
                GeometryReader { geometry in
                    HStack(spacing: 0) {
                        Spacer()
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color.ratingBest)
                            .frame(width: geometry.size.width * predictedGoals.homePercentage)
                            .frame(height: 8)
                    }
                }
                .frame(height: 8)
                .background(Color.greyA200)
                .clipShape(RoundedRectangle(cornerRadius: 2))

                // Away bar
                GeometryReader { geometry in
                    HStack(spacing: 0) {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color.ratingBest.opacity(0.5))
                            .frame(width: geometry.size.width * predictedGoals.awayPercentage)
                            .frame(height: 8)
                        Spacer()
                    }
                }
                .frame(height: 8)
                .background(Color.greyA200)
                .clipShape(RoundedRectangle(cornerRadius: 2))
            }
            .frame(height: 8)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }
}

// MARK: - Preview

#Preview("Match Prediction - Scheduled Match") {
    ScrollView {
        FSMatchPrediction(
            predictedGoals: .init(
                homeValue: 1.5,
                awayValue: 0.4,
                homeTeamLogo: "RealMadrid",
                awayTeamLogo: "Osasuna"
            ),
            insights: FSMatchInsight(
                rows: [
                    .init(
                        leadingIcon: .sportIcon("sport-soccer"),
                        text: .init([
                            .init("Most likely outcomes 1:0 or 2:1", bold: true),
                            .init(" for Madrid.")
                        ])
                    ),
                    .init(
                        leadingIcon: .teamLogo("RealMadrid"),
                        text: .init([
                            .init("Madrid ", bold: true),
                            .init("missing Bellingham (0.5 goals / match).")
                        ])
                    ),
                    .init(
                        leadingIcon: .teamLogo("Osasuna"),
                        text: .init([
                            .init("Osasuna", bold: true),
                            .init(" creates fewer chances but is effective.")
                        ])
                    )
                ],
                showAIBadge: false,
                expandButton: .init(text: "Show more insights", isExpanded: false) {
                    print("Expand insights")
                }
            )
        )
    }
    .background(Color.greyA200)
}

#Preview("Match Prediction - Different Prediction") {
    ScrollView {
        FSMatchPrediction(
            predictedGoals: .init(
                homeValue: 2.3,
                awayValue: 1.8,
                homeTeamLogo: "RealMadrid",
                awayTeamLogo: "Osasuna"
            ),
            insights: FSMatchInsight(
                rows: [
                    .init(
                        leadingIcon: .sportIcon("sport-soccer"),
                        text: .init([
                            .init("High-scoring match expected", bold: true),
                            .init(" with both teams attacking.")
                        ])
                    ),
                    .init(
                        leadingIcon: .teamLogo("RealMadrid"),
                        text: .init([
                            .init("Madrid", bold: true),
                            .init(" in excellent form with 5 consecutive wins.")
                        ])
                    )
                ],
                showAIBadge: false
            )
        )
    }
    .background(Color.greyA200)
}
