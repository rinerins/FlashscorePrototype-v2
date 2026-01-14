//
//  FSNewsArticleMedium.swift
//  FlashscorePrototype
//
//  Component: Medium-sized news article card with thumbnail and metadata
//  Category: Composed
//  Figma Node ID: 10:377 🔑 PRIMARY KEY
//  Figma Component: "News/Article/Medium"
//  SwiftUI Name: FSNewsArticleMedium ✅ (Correct naming)
//
//  Props:
//  - thumbnail: String? - Optional thumbnail image asset name
//  - topBadges: [String] - Array of badge texts for top of card
//  - headline: String - Article headline text
//  - date: String? - Optional publication date
//  - showUpdatedBadge: Bool - Show "Updated" badge in metadata
//  - showBottomSeparator: Bool - Show bottom divider line
//  - onTap: (() -> Void)? - Optional tap handler
//
//  Composition:
//  - Uses FSBadgesNewsMeta (node-id 9:239) for badges
//  - Small thumbnail: 120x80, 8px corner radius (node-id 3043:83335)
//
//  Notes:
//  - Thumbnail and badges are optional
//  - Metadata row (date + updated badge) is optional
//  - Bottom separator is optional
//  - Headline supports multi-line text with ellipsis
//

import SwiftUI

/// FlashScore medium news article card component
/// Used in news feeds and article lists
struct FSNewsArticleMedium: View {

    // MARK: - Properties

    let thumbnail: String?
    let topBadges: [String]
    let headline: String
    let date: String?
    let showUpdatedBadge: Bool
    let showBottomSeparator: Bool
    let onTap: (() -> Void)?

    // MARK: - Constants

    private let horizontalPadding: CGFloat = 16
    private let verticalPadding: CGFloat = 12
    private let contentGap: CGFloat = 16
    private let labelsGap: CGFloat = 4
    private let topBadgesGap: CGFloat = 4
    private let metadataGap: CGFloat = 8
    private let thumbnailWidth: CGFloat = 120
    private let thumbnailHeight: CGFloat = 80
    private let thumbnailCornerRadius: CGFloat = 8

    // MARK: - Initialization

    init(
        thumbnail: String? = nil,
        topBadges: [String] = [],
        headline: String,
        date: String? = nil,
        showUpdatedBadge: Bool = false,
        showBottomSeparator: Bool = true,
        onTap: (() -> Void)? = nil
    ) {
        self.thumbnail = thumbnail
        self.topBadges = topBadges
        self.headline = headline
        self.date = date
        self.showUpdatedBadge = showUpdatedBadge
        self.showBottomSeparator = showBottomSeparator
        self.onTap = onTap
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Body section
            Button(action: {
                onTap?()
            }) {
                HStack(alignment: .top, spacing: contentGap) {
                    // Thumbnail (optional)
                    if let thumbnailImage = thumbnail {
                        Image(thumbnailImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: thumbnailWidth, height: thumbnailHeight)
                            .clipShape(RoundedRectangle(cornerRadius: thumbnailCornerRadius))
                    }

                    // Labels section
                    VStack(alignment: .leading, spacing: labelsGap) {
                        // Top badges (optional)
                        if !topBadges.isEmpty {
                            HStack(spacing: topBadgesGap) {
                                ForEach(topBadges, id: \.self) { badge in
                                    FSBadgesNewsMeta.content(badge)
                                }
                            }
                        }

                        // Headline
                        Text(headline)
                            .font(.headingM)
                            .foregroundColor(.brandSlateBlack500)
                            .lineLimit(3)
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        // Metadata (optional)
                        if date != nil || showUpdatedBadge {
                            HStack(spacing: metadataGap) {
                                // Date
                                if let dateText = date {
                                    Text(dateText)
                                        .font(.labelLRegular)
                                        .foregroundColor(.greyB500)
                                }

                                // Updated badge
                                if showUpdatedBadge {
                                    FSBadgesNewsMeta.updated()
                                }

                                Spacer(minLength: 0)
                            }
                        }
                    }
                }
                .padding(.horizontal, horizontalPadding)
                .padding(.vertical, verticalPadding)
            }
            .buttonStyle(PlainButtonStyle())

            // Bottom separator (optional)
            if showBottomSeparator {
                Divider()
                    .background(Color.chalkWhite500)
                    .padding(.horizontal, horizontalPadding)
            }
        }
        .background(Color.white)
    }
}

// MARK: - Preview

#Preview("News Article Medium - Full") {
    ScrollView {
        VStack(spacing: 0) {
            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: ["Sponsored content"],
                headline: "Djokovic overcomes slow start to ease past Popyrin in four set battle",
                date: "13.08.2023",
                showUpdatedBadge: true,
                showBottomSeparator: true
            )

            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: ["Breaking"],
                headline: "ATP Tour announces new tournament schedule for 2024 season",
                date: "14.08.2023",
                showUpdatedBadge: false,
                showBottomSeparator: true
            )

            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: ["Transfer news", "Exclusive"],
                headline: "Manchester United completes signing of Brazilian midfielder in record deal",
                date: "15.08.2023",
                showUpdatedBadge: true,
                showBottomSeparator: true
            )
        }
    }
    .background(Color.greyA200)
}

#Preview("News Article Medium - Variations") {
    ScrollView {
        VStack(spacing: 16) {
            Text("With thumbnail + badges + metadata")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: ["Sponsored content"],
                headline: "Djokovic overcomes slow start to ease past Popyrin in four set battle",
                date: "13.08.2023",
                showUpdatedBadge: true
            )

            Color(hex: "E6E8E8").frame(height: 8)

            Text("No thumbnail")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            FSNewsArticleMedium(
                thumbnail: nil,
                topBadges: ["Breaking"],
                headline: "Major announcement expected from tennis federation this week",
                date: "13.08.2023",
                showUpdatedBadge: false
            )

            Color(hex: "E6E8E8").frame(height: 8)

            Text("No badges")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: [],
                headline: "Players react to new tournament format changes",
                date: "13.08.2023",
                showUpdatedBadge: true
            )

            Color(hex: "E6E8E8").frame(height: 8)

            Text("No metadata")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: ["Latest"],
                headline: "Pre-season training begins for top clubs across Europe",
                date: nil,
                showUpdatedBadge: false
            )

            Color(hex: "E6E8E8").frame(height: 8)

            Text("Minimal (headline only)")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            FSNewsArticleMedium(
                thumbnail: nil,
                topBadges: [],
                headline: "Quick news update from the field",
                date: nil,
                showUpdatedBadge: false,
                showBottomSeparator: false
            )
        }
    }
    .background(Color.greyA200)
}

#Preview("News Article Medium - Long Text") {
    ScrollView {
        VStack(spacing: 0) {
            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: ["Analysis"],
                headline: "This is a very long headline that should be truncated after three lines to maintain the card layout and prevent it from taking too much vertical space in the news feed",
                date: "13.08.2023",
                showUpdatedBadge: true
            )

            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: ["Breaking", "Exclusive", "Important"],
                headline: "Multiple badges can appear at the top of the card",
                date: "14.08.2023",
                showUpdatedBadge: false
            )
        }
    }
    .background(Color.greyA200)
}

#Preview("News Article Medium - Interactive") {
    ScrollView {
        VStack(spacing: 0) {
            FSNewsArticleMedium(
                thumbnail: "news-placeholder",
                topBadges: ["Tap me"],
                headline: "This card is tappable - try clicking it",
                date: "13.08.2023",
                showUpdatedBadge: true,
                onTap: {
                    print("News article tapped!")
                }
            )
        }
    }
    .background(Color.greyA200)
}
