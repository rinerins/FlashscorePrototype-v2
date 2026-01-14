//
//  ArticleDetailView.swift
//  FlashscorePrototype
//
//  Feature: Article detail view - Full article content with recommendations
//

import SwiftUI

struct ArticleDetailView: View {
    let article: NewsArticle
    @State private var selectedArticle: NewsArticle?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // Hero image
                Image("ArticleHero")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 240)
                    .clipped()

                // Article content
                VStack(alignment: .leading, spacing: FSSpacing.xs16) {

                    // Title
                    Text(article.title)
                        .font(.headingXL)
                        .foregroundColor(.brandSlateBlack500)

                    // Metadata
                    HStack(spacing: FSSpacing.xxs8) {
                        Text("FlashScore News, 2 hours ago")
                            .font(.labelMRegular)
                            .foregroundColor(.greyC500)


                        FSBadgesNewsMeta.updated()
                    }

                    Divider()
                        .padding(.vertical, FSSpacing.xxxs4)

                    // Article body
                    VStack(alignment: .leading, spacing: FSSpacing.xs16) {
                        Text(
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris."
                        )
                        .font(.bodyLBold)
                        .foregroundColor(.brandSlateBlack500)

                        Text(
                            "Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
                        )
                        .font(.bodyLRegular)
                        .foregroundColor(.brandSlateBlack500)

                        Text(
                            "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo."
                        )
                        .font(.bodyLRegular)
                        .foregroundColor(.brandSlateBlack500)

                        Text(
                            "Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt."
                        )
                        .font(.bodyLRegular)
                        .foregroundColor(.brandSlateBlack500)
                    }
                }
                .padding(.horizontal, FSSpacing.xs16)
                .padding(.top, FSSpacing.xs16)
                .padding(.bottom, FSSpacing.xs16)

                newsSection
            }
        }
        .background(Color.white)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Image("flashscore-default-positive")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 24)
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button(action: shareArticle) {
                    Image(FSIconName.share)
                        .resizable()
                        .frame(width: 20, height: 20)
                }
            }
        }
    }

    private func shareArticle() {
        // Share action
        print("Sharing article: \(article.title)")
    }

    // MARK: - News Section

    private var newsSection: some View {
        VStack(spacing: 0) {
            FSHeadersListSection(
                title: "Related articles"
            )

            VStack(spacing: 0) {
                // Article 1
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline:
                        "Lionel Messi scores stunning stoppage-time winner on Inter Miami debut",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: true,
                    onTap: {
                        selectedArticle =
                            MockNewsData.articles.filter {
                                $0.category == .football
                            }[0]
                    }
                )

                // Article 2
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline:
                        "Transfer News LIVE: Al-Nassr pouncing on Laporta, Neymar completes move to Al Hilal",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: true,
                    onTap: {
                        selectedArticle =
                            MockNewsData.articles.filter {
                                $0.category == .football
                            }[1]
                    }
                )

                // Article 3
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline:
                        "Manchester City complete treble with Champions League victory",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: false,
                    onTap: {
                        selectedArticle =
                            MockNewsData.articles.filter {
                                $0.category == .football
                            }[2]
                    }
                )

                // Article 4
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline:
                        "Manchester City complete treble with Champions League victory",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: false,
                    onTap: {
                        selectedArticle =
                            MockNewsData.articles.filter {
                                $0.category == .football
                            }[2]
                    }
                )

                // Article 5
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline:
                        "Manchester City complete treble with Champions League victory",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: false,
                    onTap: {
                        selectedArticle =
                            MockNewsData.articles.filter {
                                $0.category == .football
                            }[2]
                    }
                )

                // Article 6
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline:
                        "Manchester City complete treble with Champions League victory",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: false,
                    onTap: {
                        selectedArticle =
                            MockNewsData.articles.filter {
                                $0.category == .football
                            }[2]
                    }
                )

                // Article 7
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline:
                        "Manchester City complete treble with Champions League victory",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: false,
                    onTap: {
                        selectedArticle =
                            MockNewsData.articles.filter {
                                $0.category == .football
                            }[2]
                    }
                )

                // Article 8
                FSNewsArticleMedium(
                    thumbnail: "news-placeholder",
                    topBadges: [],
                    headline:
                        "Manchester City complete treble with Champions League victory",
                    date: "19.08.2023",
                    showUpdatedBadge: false,
                    showBottomSeparator: false,
                    onTap: {
                        selectedArticle =
                            MockNewsData.articles.filter {
                                $0.category == .football
                            }[2]
                    }
                )
            }
        }
    }
}

#Preview {
    NavigationStack {
        ArticleDetailView(
            article: NewsArticle(
                title: "Manchester United Sign New Star Player",
                imageName: "news-manchester",
                category: .football,
                isFeatured: true
            )
        )
    }
}
