//
//  HeadersListMain.swift
//  FlashscorePrototype
//
//  Component: Headers/List/Main - Section divider header for widgets and content blocks
//  Category: Composed
//  Figma Node ID: 435:22757 🔑 PRIMARY KEY
//  Figma Component: "Headers/List/Main"
//  SwiftUI Name: HeadersListMain ✅ (Correct naming - matches FSHeadersListMain)
//
//  Note: Old node-id was 54110:40187 - updated to 435:22757 from latest Figma link
//
//  Props:
//  - title: String - Section title text
//  - leadingIcon: String? - Optional SF Symbol icon before title (14x14)
//  - showInfoIcon: Bool - Show info icon next to title
//  - trailingLabel: String? - Optional trailing text label (e.g., "Advertisement")
//  - trailingAction: TrailingAction? - Optional trailing CTA
//  - showBottomDivider: Bool - Show bottom separator line
//  - onInfoTap: () -> Void - Action when info icon tapped
//  - onTrailingTap: () -> Void - Action when trailing CTA tapped
//
//  Variants:
//  - Title only
//  - Title with leading icon
//  - Title with info icon
//  - Title with trailing CTA (chevron)
//  - All combinations with/without bottom divider
//

import SwiftUI

/// FlashScore Headers/List/Main component
/// Used as a divider/header between various widgets or sections
struct HeadersListMain: View {

    // MARK: - Trailing Action Type

    enum TrailingAction {
        case chevron        // Disclosure chevron (20x20)
        case custom(String) // Custom SF Symbol icon

        var iconName: String {
            switch self {
            case .chevron:
                return "chevron.right"
            case .custom(let name):
                return name
            }
        }
    }

    // MARK: - Icon Type

    enum IconType {
        case sfSymbol(String)
        case customIcon(String)
    }

    // MARK: - Properties

    let title: String
    let leadingIcon: IconType?
    let showInfoIcon: Bool
    let trailingLabel: String?
    let trailingAction: TrailingAction?
    let showBottomDivider: Bool
    let onInfoTap: () -> Void
    let onTrailingTap: () -> Void

    // MARK: - Constants

    private let verticalPadding: (top: CGFloat, bottom: CGFloat) = (16, 8)
    private let horizontalPadding: (leading: CGFloat, trailing: CGFloat) = (16, 12)
    private let contentSpacing: CGFloat = 6
    private let leadingIconSize: CGFloat = 14
    private let infoIconSize: CGFloat = 14
    private let trailingIconSize: CGFloat = 20
    private let trailingPadding: CGFloat = 6

    // MARK: - Initialization

    init(
        title: String,
        leadingIcon: IconType? = nil,
        showInfoIcon: Bool = false,
        trailingLabel: String? = nil,
        trailingAction: TrailingAction? = nil,
        showBottomDivider: Bool = true,
        onInfoTap: @escaping () -> Void = {},
        onTrailingTap: @escaping () -> Void = {}
    ) {
        self.title = title
        self.leadingIcon = leadingIcon
        self.showInfoIcon = showInfoIcon
        self.trailingLabel = trailingLabel
        self.trailingAction = trailingAction
        self.showBottomDivider = showBottomDivider
        self.onInfoTap = onInfoTap
        self.onTrailingTap = onTrailingTap
    }

    // MARK: - Convenience Initializers

    /// Convenience initializer for SF Symbol leading icon
    init(
        title: String,
        leadingIcon: String?,
        showInfoIcon: Bool = false,
        trailingLabel: String? = nil,
        trailingAction: TrailingAction? = nil,
        showBottomDivider: Bool = true,
        onInfoTap: @escaping () -> Void = {},
        onTrailingTap: @escaping () -> Void = {}
    ) {
        self.title = title
        self.leadingIcon = leadingIcon.map { .sfSymbol($0) }
        self.showInfoIcon = showInfoIcon
        self.trailingLabel = trailingLabel
        self.trailingAction = trailingAction
        self.showBottomDivider = showBottomDivider
        self.onInfoTap = onInfoTap
        self.onTrailingTap = onTrailingTap
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: contentSpacing) {
                // Leading icon (optional)
                if let icon = leadingIcon {
                    switch icon {
                    case .sfSymbol(let name):
                        FSIconContainer(
                            sfSymbol: name,
                            size: .s14,
                            color: .brandSlateBlack500
                        )
                    case .customIcon(let name):
                        FSIconContainer(
                            customIcon: name,
                            size: .s14,
                            color: .brandSlateBlack500
                        )
                    }
                    
                }

                // Leading content (title + info icon)
                HStack(spacing: contentSpacing) {
                    Text(title)
                        .font(.headingL)  // 18pt bold
                        .foregroundColor(.brandSlateBlack500)
                        .lineLimit(1)

                    if showInfoIcon {
                        Button(action: onInfoTap) {
                            FSIconContainer(
                                sfSymbol: "info.circle",
                                size: .s14,
                                color: .greyC500
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // Trailing label (optional)
                if let label = trailingLabel {
                    Text(label)
                        .font(.labelXSRegular)
                        .foregroundColor(.greyC500)
                        .lineLimit(1)
                }

                // Trailing CTA (optional)
                if let action = trailingAction {
                    Button(action: onTrailingTap) {
                        FSIconContainer(
                            sfSymbol: action.iconName,
                            size: .s20,
                            color: .brandSlateBlack500
                        )
                        .padding(trailingPadding)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.top, verticalPadding.top)
            .padding(.bottom, verticalPadding.bottom)
            .padding(.leading, horizontalPadding.leading)
            .padding(.trailing, horizontalPadding.trailing)
            .background(Color.white)

            // Bottom divider
            if showBottomDivider {
                Divider()
                    .background(Color.greyA300)
            }
        }
    }
}

// MARK: - Preview

#Preview("Headers List Main - All Variants") {
    ScrollView {
        VStack(spacing: 0) {
            // Title only
            HeadersListMain(title: "Title Only")

            demoContent

            // Title with leading icon
            HeadersListMain(
                title: "With Leading Icon",
                leadingIcon: "star.fill"
            )

            demoContent

            // Title with info icon
            HeadersListMain(
                title: "With Info Icon",
                showInfoIcon: true,
                onInfoTap: {
                    print("Info tapped")
                }
            )

            demoContent

            // Title with trailing chevron
            HeadersListMain(
                title: "With Trailing CTA",
                trailingAction: .chevron,
                onTrailingTap: {
                    print("Trailing tapped")
                }
            )

            demoContent

            // All features combined
            HeadersListMain(
                title: "All Features",
                leadingIcon: "calendar",
                showInfoIcon: true,
                trailingAction: .chevron,
                onInfoTap: {
                    print("Info tapped")
                },
                onTrailingTap: {
                    print("Trailing tapped")
                }
            )

            demoContent

            // Without bottom divider
            HeadersListMain(
                title: "No Bottom Divider",
                showBottomDivider: false
            )

            demoContent
        }
    }
    .background(Color.greyA200)
}

#Preview("Headers List Main - Match Detail Context") {
    ScrollView {
        VStack(spacing: 0) {
            // Summary section
            HeadersListMain(
                title: "Match Summary",
                leadingIcon: "list.bullet",
                trailingAction: .chevron,
                onTrailingTap: {
                    print("View all summary")
                }
            )

            VStack(alignment: .leading, spacing: 12) {
                Text("First Half - France dominated with 65% possession")
                    .font(.bodyMRegular)
                    .foregroundColor(.brandSlateBlack500)

                Text("Second Half - Croatia fought back but France held on")
                    .font(.bodyMRegular)
                    .foregroundColor(.brandSlateBlack500)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white)

            // Statistics section
            HeadersListMain(
                title: "Statistics",
                showInfoIcon: true,
                trailingAction: .chevron,
                onInfoTap: {
                    print("Show stats info")
                },
                onTrailingTap: {
                    print("View all stats")
                }
            )

            VStack(spacing: 12) {
                statRow(label: "Possession", home: "58%", away: "42%")
                statRow(label: "Shots", home: "15", away: "12")
                statRow(label: "On Target", home: "7", away: "5")
            }
            .padding()
            .background(Color.white)

            // Lineup section
            HeadersListMain(
                title: "Starting Lineup",
                leadingIcon: "person.2.fill",
                trailingAction: .chevron,
                onTrailingTap: {
                    print("View full lineup")
                }
            )

            VStack(spacing: 8) {
                HStack {
                    Text("France")
                        .font(.bodyMBold)
                    Spacer()
                    Text("4-4-2")
                        .font(.bodyMRegular)
                        .foregroundColor(.greyC500)
                }
                HStack {
                    Text("Croatia")
                        .font(.bodyMBold)
                    Spacer()
                    Text("4-3-3")
                        .font(.bodyMRegular)
                        .foregroundColor(.greyC500)
                }
            }
            .padding()
            .background(Color.white)

            // Commentary section
            HeadersListMain(
                title: "Live Commentary",
                leadingIcon: "text.bubble.fill",
                showInfoIcon: true,
                onInfoTap: {
                    print("Commentary info")
                }
            )

            VStack(alignment: .leading, spacing: 12) {
                commentaryRow(time: "90'", text: "Full time whistle! France wins the World Cup!")
                commentaryRow(time: "65'", text: "Goal! Mbappé scores for France")
                commentaryRow(time: "45'", text: "Half time - France leads 2-1")
            }
            .padding()
            .background(Color.white)
        }
    }
    .background(Color.greyA200)
}

#Preview("Headers List Main - Various Icons") {
    ScrollView {
        VStack(spacing: 0) {
            HeadersListMain(
                title: "Odds Comparison",
                leadingIcon: "chart.bar.fill",
                trailingAction: .chevron
            )
            demoContent

            HeadersListMain(
                title: "Player Stats",
                leadingIcon: "person.fill",
                showInfoIcon: true,
                trailingAction: .chevron
            )
            demoContent

            HeadersListMain(
                title: "Team News",
                leadingIcon: "newspaper.fill",
                trailingAction: .chevron
            )
            demoContent

            HeadersListMain(
                title: "Venue Information",
                leadingIcon: "mappin.circle.fill",
                showInfoIcon: true
            )
            demoContent

            HeadersListMain(
                title: "Match Officials",
                leadingIcon: "person.badge.shield.checkmark.fill"
            )
            demoContent

            HeadersListMain(
                title: "Weather Conditions",
                leadingIcon: "cloud.sun.fill"
            )
            demoContent

            HeadersListMain(
                title: "H2H History",
                leadingIcon: "arrow.left.arrow.right",
                trailingAction: .chevron
            )
            demoContent
        }
    }
    .background(Color.greyA200)
}

#Preview("Headers List Main - Without Dividers") {
    VStack(spacing: 16) {
        HeadersListMain(
            title: "Section 1",
            showBottomDivider: false
        )

        HeadersListMain(
            title: "Section 2",
            showBottomDivider: false
        )

        HeadersListMain(
            title: "Section 3",
            showBottomDivider: false
        )
    }
    .padding()
    .background(Color.greyA200)
}

#Preview("Headers List Main - With Advertisement Label") {
    ScrollView {
        VStack(spacing: 0) {
            // Title with Advertisement label only
            HeadersListMain(
                title: "Sponsored Content",
                trailingLabel: "Advertisement"
            )

            demoContent

            // With leading icon and Advertisement label
            HeadersListMain(
                title: "Betting Odds",
                leadingIcon: "chart.bar.fill",
                trailingLabel: "Advertisement"
            )

            demoContent

            // With Advertisement label and trailing chevron
            HeadersListMain(
                title: "Partner Offers",
                trailingLabel: "Advertisement",
                trailingAction: .chevron,
                onTrailingTap: {
                    print("View all offers")
                }
            )

            demoContent

            // All features with Advertisement
            HeadersListMain(
                title: "Premium Stats",
                leadingIcon: "star.fill",
                showInfoIcon: true,
                trailingLabel: "Advertisement",
                trailingAction: .chevron,
                onInfoTap: {
                    print("Info tapped")
                },
                onTrailingTap: {
                    print("View premium")
                }
            )

            demoContent
        }
    }
    .background(Color.greyA200)
}

// MARK: - Helper Views

private var demoContent: some View {
    VStack {
        Text("Content goes here")
            .font(.bodyMRegular)
            .foregroundColor(.greyC500)
            .padding()
    }
    .frame(maxWidth: .infinity)
    .background(Color.white)
}

private func statRow(label: String, home: String, away: String) -> some View {
    HStack {
        Text(home)
            .font(.bodyMBold)
            .foregroundColor(.brandSlateBlack500)
            .frame(width: 50, alignment: .trailing)

        Spacer()

        Text(label)
            .font(.bodyMRegular)
            .foregroundColor(.greyC500)

        Spacer()

        Text(away)
            .font(.bodyMBold)
            .foregroundColor(.brandSlateBlack500)
            .frame(width: 50, alignment: .leading)
    }
}

private func commentaryRow(time: String, text: String) -> some View {
    HStack(alignment: .top, spacing: 12) {
        Text(time)
            .font(.labelLBold)
            .foregroundColor(.brandRed500)
            .frame(width: 40, alignment: .leading)

        Text(text)
            .font(.bodyMRegular)
            .foregroundColor(.brandSlateBlack500)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
