//
//  FSMatchInsight.swift
//  FlashscorePrototype
//
//  Component: Match Insights card (AI-assisted predictions)
//  Category: Widget
//  Figma Node ID: 54148:14607 🔑 PRIMARY KEY
//  Figma Component: "Rows/MatchInsights"
//  Correct Name: FSRowsMatchInsights (WRONG: FSMatchInsight - violates naming rule!)
//

import SwiftUI

/// Match insights card displaying AI-assisted match predictions and analysis
/// Supports multiple insight rows with optional icons and expandable content
struct FSMatchInsight: View {

    // MARK: - Insight Row Model

    struct InsightRow: Identifiable {
        let id = UUID()
        let leadingIcon: LeadingIcon?
        let text: AttributedText

        enum LeadingIcon {
            case teamLogo(String)           // Team logo from assets
            case sportIcon(String)          // Sport icon (e.g., soccer ball)
            case customIcon(String)         // Any custom icon

            var iconName: String {
                switch self {
                case .teamLogo(let name): return name
                case .sportIcon(let name): return name
                case .customIcon(let name): return name
                }
            }

            var size: FSIconContainer.IconSize {
                switch self {
                case .teamLogo: return .s16
                case .sportIcon: return .s14
                case .customIcon: return .s16
                }
            }

            /// Tint color to apply (nil preserves original asset colors)
            var tintColor: Color? {
                switch self {
                case .teamLogo:
                    // Team logos always preserve their original colors
                    return nil
                case .sportIcon:
                    // Sport icons use brand slate black tint
                    return .brandSlateBlack500
                case .customIcon:
                    // Custom icons preserve original colors by default
                    return nil
                }
            }
        }
    }

    // MARK: - Attributed Text Model

    struct AttributedText {
        let segments: [TextSegment]

        struct TextSegment {
            let text: String
            let isBold: Bool

            init(_ text: String, bold: Bool = false) {
                self.text = text
                self.isBold = bold
            }
        }

        init(_ segments: [TextSegment]) {
            self.segments = segments
        }

        // Convenience initializer for simple text
        init(_ text: String, bold: Bool = false) {
            self.segments = [TextSegment(text, bold: bold)]
        }
    }

    // MARK: - Properties

    let rows: [InsightRow]
    let showAIBadge: Bool
    let expandButton: ExpandButton?

    struct ExpandButton {
        let text: String
        let isExpanded: Bool
        let action: () -> Void

        init(text: String = "Show more insights", isExpanded: Bool = false, action: @escaping () -> Void) {
            self.text = text
            self.isExpanded = isExpanded
            self.action = action
        }
    }

    // MARK: - Initialization

    init(
        rows: [InsightRow],
        showAIBadge: Bool = false,
        expandButton: ExpandButton? = nil
    ) {
        self.rows = rows
        self.showAIBadge = showAIBadge
        self.expandButton = expandButton
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Insight rows
            VStack(alignment: .leading, spacing: 0) {
                ForEach(Array(rows.enumerated()), id: \.element.id) { index, row in
                    InsightRowView(
                        row: row,
                        showAIBadge: showAIBadge && index == 0,
                        isFirstRow: index == 0
                    )

                    if index < rows.count - 1 {
                        Spacer()
                            .frame(height: 4)
                    }
                }
            }

            // Expand button (if provided)
            if let button = expandButton {
                VStack(spacing: 0) {
                    Spacer()
                        .frame(height: 8)

                    Button {
                        button.action()
                    } label: {
                        HStack(spacing: 6) {
                            Text(button.text)
                                .font(.subtitle2Bold)
                                .foregroundColor(.brandSlateBlack500)

                            FSIconContainer(
                                customIcon: button.isExpanded ? "action-navigation-arrow-up" : "action-navigation-arrow-down",
                                size: .s14,
                                color: .brandSlateBlack500
                            )
                        }
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity)
                    }
                }
            }
        }
        .padding(12)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.greyA300, lineWidth: 1)
        )
    }
}

// MARK: - Insight Row View

private struct InsightRowView: View {
    let row: FSMatchInsight.InsightRow
    let showAIBadge: Bool
    let isFirstRow: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            // Leading icon
            if let leadingIcon = row.leadingIcon {
                FSIconContainer(
                    customIcon: leadingIcon.iconName,
                    size: leadingIcon.size,
                    color: leadingIcon.tintColor
                )
                .frame(width: leadingIcon.size.dimension, height: leadingIcon.size.dimension, alignment: .top)
            }

            // Text content
            AttributedTextView(attributedText: row.text)
                .frame(maxWidth: .infinity, alignment: .leading)

            // AI badge (if shown)
            if showAIBadge {
                FSIconContainer(
                    customIcon: "ai-prediction",
                    size: .s14
                )
                .frame(width: 14, height: 14, alignment: .top)
            }
        }
    }
}

// MARK: - Attributed Text View

private struct AttributedTextView: View {
    let attributedText: FSMatchInsight.AttributedText

    var body: some View {
        // Create Text with attributed segments
        let combinedText = attributedText.segments.reduce(Text("")) { result, segment in
            let segmentText = Text(segment.text)
                .font(segment.isBold ? Font.bodyMBold : Font.bodyMRegular)
            return result + segmentText
        }

        return combinedText
            .foregroundColor(Color.brandSlateBlack500)
            .lineSpacing(6) // 20px line height - 14px font size = 6px spacing
            .fixedSize(horizontal: false, vertical: true)
    }
}

// MARK: - Convenience Initializers

extension FSMatchInsight {
    /// Create a simple single-row insight
    static func simple(
        text: String,
        bold: Bool = false,
        leadingIcon: InsightRow.LeadingIcon? = nil,
        showAIBadge: Bool = false
    ) -> FSMatchInsight {
        FSMatchInsight(
            rows: [
                InsightRow(
                    leadingIcon: leadingIcon,
                    text: AttributedText(text, bold: bold)
                )
            ],
            showAIBadge: showAIBadge
        )
    }
}

// MARK: - Preview

#Preview("Match Insight - Single Row") {
    ScrollView {
        VStack(spacing: 16) {
            // Simple insight with sport icon
            FSMatchInsight(
                rows: [
                    .init(
                        leadingIcon: .customIcon("high-performance"),
                        text: .init([
                            .init("Mbappe", bold: true),
                            .init(" scored 5 goals in last 4 games.")
                        ])
                    )
                ]
            )

            // Simple insight with AI badge
            FSMatchInsight(
                rows: [
                    .init(
                        leadingIcon: nil,
                        text: .init([
                            .init("Without Bellingham", bold: true),
                            .init(", Real Madrid's average goals per game historically fall by 0.4 goals.")
                        ])
                    )
                ],
                showAIBadge: true
            )
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("Match Insight - Multiple Rows") {
    ScrollView {
        VStack(spacing: 16) {
            // Multiple insights with mixed icons
            FSMatchInsight(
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
                    print("Expand tapped")
                }
            )
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("Match Insight - Long Form") {
    ScrollView {
        VStack(spacing: 16) {
            // Long-form insights with AI badge
            FSMatchInsight(
                rows: [
                    .init(
                        leadingIcon: .teamLogo("FortunaLigaSpartaPraha"),
                        text: .init([
                            .init("Sparta ", bold: true),
                            .init("arrive full of confidence after four straight wins, led by "),
                            .init("Haraslín", bold: true),
                            .init(" and "),
                            .init("Kuchta", bold: true),
                            .init(" in form. Their pressing and set-piece strength could expose Rijeka's shaky back line.")
                        ])
                    ),
                    .init(
                        leadingIcon: .teamLogo("Rijeka"),
                        text: .init([
                            .init("Rijeka", bold: true),
                            .init(" miss creative leader "),
                            .init("Damir Kreilach", bold: true),
                            .init(" and have struggled to convert chances lately. Home support and pace on the wings remain their best hope to challenge Sparta's structure.")
                        ])
                    )
                ],
                showAIBadge: true
            )
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("Match Insight - Fluminense vs Chelsea") {
    ScrollView {
        VStack(spacing: 16) {
            FSMatchInsight(
                rows: [
                    .init(
                        leadingIcon: .teamLogo("RealMadrid"), // TODO: Replace with Fluminense logo
                        text: .init([
                            .init("Fluminense", bold: true),
                            .init(" rely on "),
                            .init("Thiago Silva's", bold: true),
                            .init(" experience and "),
                            .init("Cano's", bold: true),
                            .init(" finishing. Their patient build-up and home support could challenge Chelsea's tempo.")
                        ])
                    ),
                    .init(
                        leadingIcon: .teamLogo("Chelsea"),
                        text: .init([
                            .init("Chelsea", bold: true),
                            .init(" travel as favourites with "),
                            .init("Palmer", bold: true),
                            .init(" and "),
                            .init("Nkunku", bold: true),
                            .init(" in form. "),
                            .init("Pochettino's", bold: true),
                            .init(" side look to exploit Fluminense's slower defence through pace and pressing.")
                        ])
                    )
                ],
                showAIBadge: true
            )
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("Match Insight - With Expand Button") {
    ScrollView {
        VStack(spacing: 16) {
            FSMatchInsight(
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
                            .init("Madrid", bold: true),
                            .init(" creates more chances but is wasteful")
                        ])
                    ),
                    .init(
                        leadingIcon: .teamLogo("Osasuna"),
                        text: .init([
                            .init("Osasuna", bold: true),
                            .init(" effective but defence is leaky")
                        ])
                    )
                ],
                showAIBadge: true,
                expandButton: .init(text: "Show 9 more insights", isExpanded: false) {
                    print("Expand clicked")
                }
            )
        }
        .padding()
    }
    .background(Color.greyA200)
}
