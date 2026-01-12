//
//  FSStreamingWidget.swift
//  FlashscorePrototype
//
//  Component: Streaming Widget
//  Category: Widget
//
//  Based on Figma: Match/Streaming/Widget (node-id=30169:103982)
//
//  Props:
//  - streamingServices: [String] - List of streaming service names
//  - showDisclaimer: Bool - Show disclaimer text at bottom
//  - disclaimerText: String? - Custom disclaimer text
//  - showBottomSeparator: Bool - Show bottom divider line
//  - onServiceTap: (String) -> Void - Action when service badge tapped
//

import SwiftUI

/// FlashScore Streaming Widget
/// Displays available streaming platforms for a match
struct FSStreamingWidget: View {

    // MARK: - Properties

    let streamingServices: [String]
    let showDisclaimer: Bool
    let disclaimerText: String?
    let showBottomSeparator: Bool
    let onServiceTap: (String) -> Void

    // MARK: - Constants

    private let headerHeight: CGFloat = 24
    private let badgeHeight: CGFloat = 24
    private let badgeSpacing: CGFloat = 8
    private let badgeCornerRadius: CGFloat = 4
    private let iconSize: CGFloat = 8

    // MARK: - Initialization

    init(
        streamingServices: [String],
        showDisclaimer: Bool = true,
        disclaimerText: String? = nil,
        showBottomSeparator: Bool = false,
        onServiceTap: @escaping (String) -> Void = { _ in }
    ) {
        self.streamingServices = streamingServices
        self.showDisclaimer = showDisclaimer
        self.disclaimerText = disclaimerText
        self.showBottomSeparator = showBottomSeparator
        self.onServiceTap = onServiceTap
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Header
            header

            // Streaming badges
            streamingBadges
                .padding(.top, 12)
                .padding(.horizontal, 16)
                .background(Color.white)

            // Disclaimer
            if showDisclaimer {
                disclaimer
            }
        }
        .background(Color.white)
        .overlay(alignment: .bottom) {
            if showBottomSeparator {
                Divider()
                    .background(Color.greyA300)
            }
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack(spacing: 8) {
            Text("LIVE STREAMING")
                .font(.overline2Bold)
                .foregroundColor(.greyC500)
                .textCase(.uppercase)

            Spacer()

            Text("Advertisement")
                .font(.overline6Reg)
                .foregroundColor(.greyC500)
        }
        .frame(height: headerHeight)
        .padding(.leading, 16)
        .padding(.trailing, 10)
        .background(Color.greyA200)
    }

    // MARK: - Streaming Badges

    private var streamingBadges: some View {
        FlowLayout(spacing: badgeSpacing) {
            ForEach(streamingServices, id: \.self) { service in
                Button(action: {
                    onServiceTap(service)
                }) {
                    HStack(spacing: 4) {
                        Text(service)
                            .font(.captionMRegular)
                            .foregroundColor(.brandSlateBlack500)

                        FSIconContainer(
                            customIcon: "action-external-link",
                            size: .xxs8,
                            color: .greyC500
                        )
                    }
                    .frame(height: badgeHeight)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: badgeCornerRadius)
                            .stroke(Color.greyA300, lineWidth: 1)
                    )
                    .cornerRadius(badgeCornerRadius)
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: - Disclaimer

    private var disclaimer: some View {
        Text(disclaimerText ?? defaultDisclaimerText)
            .font(.overline3Reg)
            .foregroundColor(.greyC500)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity)
            .background(Color.white)
    }

    // MARK: - Default Disclaimer Text

    private var defaultDisclaimerText: String {
        "¹) For new customers at bet365. Min deposit requirement. Free Bets are paid as Bet Credits and are available for use upon settlement of bets to value of qualifying deposit. Min odds, bet and payment method exclusions apply. Returns exclude Bet Credits stake. Time limits and T&Cs apply. Registration required. 18+"
    }
}

// MARK: - Flow Layout

/// Custom layout that wraps content like a flow layout
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = FlowResult(
            in: proposal.replacingUnspecifiedDimensions().width,
            subviews: subviews,
            spacing: spacing
        )
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = FlowResult(
            in: bounds.width,
            subviews: subviews,
            spacing: spacing
        )
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.positions[index].x, y: bounds.minY + result.positions[index].y), proposal: .unspecified)
        }
    }

    struct FlowResult {
        var size: CGSize = .zero
        var positions: [CGPoint] = []

        init(in maxWidth: CGFloat, subviews: Subviews, spacing: CGFloat) {
            var x: CGFloat = 0
            var y: CGFloat = 0
            var lineHeight: CGFloat = 0

            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)

                if x + size.width > maxWidth && x > 0 {
                    // Move to next line
                    x = 0
                    y += lineHeight + spacing
                    lineHeight = 0
                }

                positions.append(CGPoint(x: x, y: y))
                lineHeight = max(lineHeight, size.height)
                x += size.width + spacing
            }

            self.size = CGSize(width: maxWidth, height: y + lineHeight)
        }
    }
}

// MARK: - Preview

#Preview("Streaming Widget - Default") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                streamingServices: [
                    "ESPN+",
                    "DAZN",
                    "Paramount+",
                    "fuboTV",
                    "Peacock"
                ]
            )
        }
        .background(Color.greyA200)
    }
}

#Preview("Streaming Widget - Many Services") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                streamingServices: [
                    "ESPN+",
                    "DAZN",
                    "Paramount+",
                    "fuboTV",
                    "Peacock",
                    "Apple TV+",
                    "Amazon Prime",
                    "YouTube TV"
                ],
                showDisclaimer: true,
                showBottomSeparator: true
            )
        }
        .background(Color.greyA200)
    }
}

#Preview("Streaming Widget - No Disclaimer") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                streamingServices: [
                    "ESPN+",
                    "DAZN",
                    "Paramount+"
                ],
                showDisclaimer: false,
                showBottomSeparator: false
            )
        }
        .background(Color.greyA200)
    }
}

#Preview("Streaming Widget - Custom Disclaimer") {
    ScrollView {
        VStack(spacing: 16) {
            FSStreamingWidget(
                streamingServices: [
                    "ESPN+",
                    "DAZN"
                ],
                showDisclaimer: true,
                disclaimerText: "Streaming availability may vary by region. Check with your provider for details.",
                showBottomSeparator: true
            )
        }
        .background(Color.greyA200)
    }
}
