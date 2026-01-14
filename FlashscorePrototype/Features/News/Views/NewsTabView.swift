//
//  NewsTabView.swift
//  FlashscorePrototype
//
//  Feature: News - News articles feed
//
//  Shows a scrollable list of news articles using FSNewsArticleMedium component
//

import SwiftUI

/// News feed view displaying list of articles
struct NewsTabView: View {

    // MARK: - State

    @State private var selectedArticle: NewsArticle?
    @State private var showSportPicker = false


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
                            selectedArticle = MockNewsData.articles[0]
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
                            selectedArticle = MockNewsData.articles[1]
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
                            selectedArticle = MockNewsData.articles[2]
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
                            selectedArticle = MockNewsData.articles[3]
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
                            selectedArticle = MockNewsData.articles[4]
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
                            selectedArticle = MockNewsData.articles[5]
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
                            selectedArticle = MockNewsData.articles[6]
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
                            selectedArticle = MockNewsData.articles[7]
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
                            selectedArticle = MockNewsData.articles[8]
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
                            selectedArticle = MockNewsData.articles[9]
                        }
                    )
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(item: $selectedArticle) { article in
                ArticleDetailView(article: article)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { showSportPicker = true }) {
                        HStack(spacing: 8) {
                            Image("flashscore-symbol-positive")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 24)
                            Text("News")
                                .font(.headingL)
                        }
                    }
                }

                
            }
        }
    }
}

// MARK: - Preview

#Preview("News View") {
    NewsTabView()
}
