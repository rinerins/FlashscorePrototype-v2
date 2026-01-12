//
//  FSMatchPrediction.swift
//  FlashscorePrototype
//
//  Component: Match Prediction Widget
//  Category: Widget
//
//  Based on Figma: FSMatchPrediction (node-id=54113:3552)
//
//  Props:
//  - homeTeam: TeamPrediction - Home team data
//  - awayTeam: TeamPrediction - Away team data
//  - insights: [Insight] - List of prediction insights
//  - isExpanded: Binding<Bool> - Expanded state
//  - onShowMore: () -> Void - Action when show more tapped
//

import SwiftUI

/// FlashScore Match Prediction Widget
/// Displays predicted goals and AI-powered match insights
struct FSMatchPrediction: View {

    // MARK: - Models

    struct TeamPrediction {
        let name: String
        let logo: String
        let predictedGoals: Double

        var goalsString: String {
            String(format: "%.1f", predictedGoals)
        }
    }

    struct Insight {
        let icon: InsightIcon
        let text: AttributedText

        enum InsightIcon {
            case soccer
            case team(String) // Team logo name

            var iconName: String? {
                if case .soccer = self {
                    return "soccerball"
                }
                return nil
            }

            var teamLogo: String? {
                if case .team(let logo) = self {
                    return logo
                }
                return nil
            }
        }

        struct AttributedText {
            let boldPart: String
            let regularPart: String

            var full: String {
                boldPart + regularPart
            }
        }
    }

    // MARK: - Properties

    let homeTeam: TeamPrediction
    let awayTeam: TeamPrediction
    let insights: [Insight]
    @Binding var isExpanded: Bool
    let onShowMore: () -> Void

    // MARK: - Constants

    private let headerIconSize: CGFloat = 14
    private let teamLogoSize: CGFloat = 20
    private let insightIconSize: CGFloat = 16
    private let barHeight: CGFloat = 8
    private let barCornerRadius: CGFloat = 2
    private let barGap: CGFloat = 3
    private let contentPadding: CGFloat = 12
    private let contentBorderRadius: CGFloat = 8

    // MARK: - Computed

    private var totalGoals: Double {
        homeTeam.predictedGoals + awayTeam.predictedGoals
    }

    private var homePercentage: CGFloat {
        guard totalGoals > 0 else { return 0.5 }
        return CGFloat(homeTeam.predictedGoals / totalGoals)
    }

    private var awayPercentage: CGFloat {
        guard totalGoals > 0 else { return 0.5 }
        return CGFloat(awayTeam.predictedGoals / totalGoals)
    }

    // MARK: - Initialization

    init(
        homeTeam: TeamPrediction,
        awayTeam: TeamPrediction,
        insights: [Insight],
        isExpanded: Binding<Bool> = .constant(false),
        onShowMore: @escaping () -> Void = {}
    ) {
        self.homeTeam = homeTeam
        self.awayTeam = awayTeam
        self.insights = insights
        self._isExpanded = isExpanded
        self.onShowMore = onShowMore
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HeadersListMain(
                title: "Match Prediction",
                leadingIcon: .customIcon("ai-prediction"),
                showInfoIcon: true,
                onInfoTap: {
                    print("Show prediction info")
                }
            )

            // Content
            VStack(spacing: 8) {
                // Predicted Goals Chart
                predictionChart
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)

                // Insights Content Box
                insightsBox
                    .padding(.horizontal, 16)
            }
            .padding(.vertical, 8)
            .background(Color.white)
        }
    }

    // MARK: - Prediction Chart

    private var predictionChart: some View {
        VStack(spacing: 8) {
            // Top row with team logos and values
            HStack {
                // Home team
                HStack(spacing: 4) {
                    FSIconContainer(
                        customIcon: homeTeam.logo,
                        size: .s20
                    )

                    Text(homeTeam.goalsString)
                        .font(.captionMBold) // 14pt bold
                        .foregroundColor(.brandSlateBlack500)
                }

                Spacer()

                Text("Predicted Goals")
                    .font(.captionMBold) // 14pt bold
                    .foregroundColor(.brandSlateBlack500)

                Spacer()

                // Away team
                HStack(spacing: 4) {
                    Text(awayTeam.goalsString)
                        .font(.captionMBold) // 14pt bold
                        .foregroundColor(.brandSlateBlack500)

                    FSIconContainer(
                        customIcon: awayTeam.logo,
                        size: .s20
                    )
                }
            }

            // Horizontal bars
            GeometryReader { geometry in
                HStack(spacing: barGap) {
                    // Home team bar (left)
                    ZStack(alignment: .trailing) {
                        RoundedRectangle(cornerRadius: barCornerRadius)
                            .fill(Color.greyA300)

                        RoundedRectangle(cornerRadius: barCornerRadius)
                            .fill(Color.blue)
                            .frame(width: geometry.size.width * 0.5 * homePercentage)
                    }

                    // Away team bar (right)
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: barCornerRadius)
                            .fill(Color.greyA300)

                        RoundedRectangle(cornerRadius: barCornerRadius)
                            .fill(Color.blue.opacity(0.5))
                            .frame(width: geometry.size.width * 0.5 * awayPercentage)
                    }
                }
                .frame(height: barHeight)
            }
            .frame(height: barHeight)
        }
    }

    // MARK: - Insights Box

    private var insightsBox: some View {
        VStack(spacing: 16) {
            // Insights list
            VStack(spacing: 8) {
                ForEach(Array(insights.prefix(3).enumerated()), id: \.offset) { index, insight in
                    insightRow(insight)
                }
            }

            // Show more button
            if insights.count > 3 {
                Button(action: {
                    withAnimation {
                        isExpanded.toggle()
                        onShowMore()
                    }
                }) {
                    HStack(spacing: 6) {
                        Text(isExpanded ? "Show less insights" : "Show more insights")
                            .font(.subtitle2Bold) // 12pt bold
                            .foregroundColor(.brandSlateBlack500)

                        FSIconContainer(
                            sfSymbol: isExpanded ? "chevron.up" : "chevron.down",
                            size: .s14,
                            color: .brandSlateBlack500
                        )
                    }
                    .padding(.vertical, 8)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(contentPadding)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: contentBorderRadius)
                .stroke(Color.greyA300, lineWidth: 1)
        )
    }

    // MARK: - Insight Row

    private func insightRow(_ insight: Insight) -> some View {
        HStack(alignment: .top, spacing: 8) {
            // Icon
            if let iconName = insight.icon.iconName {
                FSIconContainer(
                    sfSymbol: iconName,
                    size: .s14,
                    color: .brandSlateBlack500
                )
                .frame(width: 16, height: 16)
            } else if let teamLogo = insight.icon.teamLogo {
                FSIconContainer(
                    customIcon: teamLogo,
                    size: .s16
                )
            }

            // Text with bold and regular parts
            Text(attributedInsightText(insight.text))
                .font(.bodyMRegular) // 14pt regular
                .foregroundColor(.brandSlateBlack500)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: - Attributed Text Helper

    private func attributedInsightText(_ text: Insight.AttributedText) -> AttributedString {
        var result = AttributedString()

        var bold = AttributedString(text.boldPart)
        bold.font = .bodyMBold
        result.append(bold)

        var regular = AttributedString(text.regularPart)
        regular.font = .bodyMRegular
        result.append(regular)

        return result
    }
}

// MARK: - Preview

#Preview("Match Prediction - Default") {
    ScrollView {
        VStack(spacing: 16) {
            FSMatchPrediction(
                homeTeam: .init(
                    name: "Real Madrid",
                    logo: "Real",
                    predictedGoals: 1.5
                ),
                awayTeam: .init(
                    name: "Osasuna",
                    logo: "Barcelona",
                    predictedGoals: 0.4
                ),
                insights: [
                    .init(
                        icon: .soccer,
                        text: .init(
                            boldPart: "Most likely outcomes 1:0 or 2:1",
                            regularPart: " for Madrid."
                        )
                    ),
                    .init(
                        icon: .team("Real"),
                        text: .init(
                            boldPart: "Madrid ",
                            regularPart: "missing Bellingham (0.5 goals / match)."
                        )
                    ),
                    .init(
                        icon: .team("Barcelona"),
                        text: .init(
                            boldPart: "Osasuna",
                            regularPart: " creates fewer chances but is effective."
                        )
                    )
                ]
            )
        }
        .background(Color.greyA200)
    }
}

#Preview("Match Prediction - High Scoring") {
    ScrollView {
        VStack(spacing: 16) {
            FSMatchPrediction(
                homeTeam: .init(
                    name: "Man City",
                    logo: "Man United",
                    predictedGoals: 2.8
                ),
                awayTeam: .init(
                    name: "Liverpool",
                    logo: "Liverpool",
                    predictedGoals: 2.1
                ),
                insights: [
                    .init(
                        icon: .soccer,
                        text: .init(
                            boldPart: "High-scoring match expected",
                            regularPart: " with both teams to score."
                        )
                    ),
                    .init(
                        icon: .team("Man United"),
                        text: .init(
                            boldPart: "Man City ",
                            regularPart: "averaging 2.5 goals per home game."
                        )
                    ),
                    .init(
                        icon: .team("Liverpool"),
                        text: .init(
                            boldPart: "Liverpool ",
                            regularPart: "has scored in last 8 away matches."
                        )
                    )
                ]
            )
        }
        .background(Color.greyA200)
    }
}

#Preview("Match Prediction - Low Scoring") {
    ScrollView {
        VStack(spacing: 16) {
            FSMatchPrediction(
                homeTeam: .init(
                    name: "Atletico Madrid",
                    logo: "Real",
                    predictedGoals: 0.7
                ),
                awayTeam: .init(
                    name: "Sevilla",
                    logo: "Barcelona",
                    predictedGoals: 0.5
                ),
                insights: [
                    .init(
                        icon: .soccer,
                        text: .init(
                            boldPart: "Defensive battle expected",
                            regularPart: " with likely 0-0 or 1-0 result."
                        )
                    ),
                    .init(
                        icon: .team("Real"),
                        text: .init(
                            boldPart: "Atletico ",
                            regularPart: "has strongest defense in league (0.4 goals conceded)."
                        )
                    ),
                    .init(
                        icon: .team("Barcelona"),
                        text: .init(
                            boldPart: "Sevilla ",
                            regularPart: "scored only 2 goals in last 5 away games."
                        )
                    )
                ]
            )
        }
        .background(Color.greyA200)
    }
}

#Preview("Match Prediction - Balanced") {
    ScrollView {
        VStack(spacing: 16) {
            FSMatchPrediction(
                homeTeam: .init(
                    name: "Chelsea",
                    logo: "England",
                    predictedGoals: 1.2
                ),
                awayTeam: .init(
                    name: "Arsenal",
                    logo: "Argentina",
                    predictedGoals: 1.1
                ),
                insights: [
                    .init(
                        icon: .soccer,
                        text: .init(
                            boldPart: "Evenly matched teams",
                            regularPart: " with draw most likely outcome."
                        )
                    ),
                    .init(
                        icon: .team("England"),
                        text: .init(
                            boldPart: "Chelsea ",
                            regularPart: "won 3 of last 5 home matches."
                        )
                    ),
                    .init(
                        icon: .team("Argentina"),
                        text: .init(
                            boldPart: "Arsenal ",
                            regularPart: "unbeaten in last 4 away games."
                        )
                    ),
                    .init(
                        icon: .soccer,
                        text: .init(
                            boldPart: "Historical H2H",
                            regularPart: " shows 60% of matches end in draw."
                        )
                    ),
                    .init(
                        icon: .team("England"),
                        text: .init(
                            boldPart: "Both teams ",
                            regularPart: "have similar xG (expected goals) stats."
                        )
                    )
                ]
            )
        }
        .background(Color.greyA200)
    }
}
