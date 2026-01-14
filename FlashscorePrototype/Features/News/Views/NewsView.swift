//
//  NewsView.swift
//  FlashscorePrototype
//
//  Feature: News - News articles feed
//
//  Shows a scrollable list of news articles using FSNewsArticleMedium component
//

import SwiftUI

/// News feed view displaying list of articles
struct NewsView: View {

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // Article 1
                    FSNewsArticleMedium(
                        thumbnail: "news-placeholder",
                        topBadges: ["Sponsored content"],
                        headline: "Djokovic overcomes slow start to ease past Popyrin in four set battle",
                        date: "13.08.2023",
                        showUpdatedBadge: true,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 2
                    FSNewsArticleMedium(
                        thumbnail: "news-placeholder",
                        topBadges: ["Breaking"],
                        headline: "ATP Tour announces new tournament schedule for 2024 season",
                        date: "14.08.2023",
                        showUpdatedBadge: false,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 3
                    FSNewsArticleMedium(
                        thumbnail: "news-placeholder",
                        topBadges: ["Transfer news", "Exclusive"],
                        headline: "Manchester United completes signing of Brazilian midfielder in record deal",
                        date: "15.08.2023",
                        showUpdatedBadge: true,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 4
                    FSNewsArticleMedium(
                        thumbnail: "news-placeholder",
                        topBadges: ["Analysis"],
                        headline: "How tactical changes are reshaping modern football",
                        date: "15.08.2023",
                        showUpdatedBadge: false,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 5
                    FSNewsArticleMedium(
                        thumbnail: nil,
                        topBadges: ["Opinion"],
                        headline: "The rise of young talent in European leagues",
                        date: "16.08.2023",
                        showUpdatedBadge: false,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 6
                    FSNewsArticleMedium(
                        thumbnail: "news-placeholder",
                        topBadges: [],
                        headline: "Premier League weekend preview: Key matches to watch",
                        date: "17.08.2023",
                        showUpdatedBadge: true,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 7
                    FSNewsArticleMedium(
                        thumbnail: "news-placeholder",
                        topBadges: ["Interview"],
                        headline: "Exclusive: Manager discusses team's strategy for upcoming season",
                        date: "17.08.2023",
                        showUpdatedBadge: false,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 8
                    FSNewsArticleMedium(
                        thumbnail: "news-placeholder",
                        topBadges: ["Latest"],
                        headline: "Injury update: Star player expected to return next week",
                        date: "18.08.2023",
                        showUpdatedBadge: true,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 9
                    FSNewsArticleMedium(
                        thumbnail: nil,
                        topBadges: ["Statistics"],
                        headline: "By the numbers: Most impressive performances this season",
                        date: "18.08.2023",
                        showUpdatedBadge: false,
                        showBottomSeparator: true,
                        onTap: {
                            print("Article tapped")
                        }
                    )

                    // Article 10
                    FSNewsArticleMedium(
                        thumbnail: "news-placeholder",
                        topBadges: ["Video"],
                        headline: "Match highlights: Best goals from the weekend",
                        date: "19.08.2023",
                        showUpdatedBadge: false,
                        showBottomSeparator: false,
                        onTap: {
                            print("Article tapped")
                        }
                    )
                }
            }
            .background(Color.greyA200)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Image("flashscore-default-positive")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 24)
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "square.and.arrow.up")
                            .foregroundColor(.brandSlateBlack500)
                    }
                }
            }
        }
    }
}

// MARK: - Preview

#Preview("News View") {
    NewsView()
}
