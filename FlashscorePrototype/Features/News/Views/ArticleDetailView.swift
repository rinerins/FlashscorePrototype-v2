//
//  ArticleDetailView.swift
//  FlashscorePrototype
//
//  Feature: Article detail view - Full article content with recommendations
//

import SwiftUI

struct ArticleDetailView: View {
    let article: NewsArticle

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
                    // Category badge
                    Text(article.category.displayName)
                        .font(.labelMBold)
                        .foregroundColor(.brandRed500)
                        .padding(.horizontal, FSSpacing.xs16)
                        .padding(.vertical, FSSpacing.xxxs4)
                        .background(Color.brandRed50)
                        .cornerRadius(4)

                    // Title
                    Text(article.title)
                        .font(.headingM)
                        .foregroundColor(.brandSlateBlack500)

                    // Metadata
                    HStack(spacing: FSSpacing.xxs8) {
                        Text("FlashScore News")
                            .font(.labelMRegular)
                            .foregroundColor(.greyC500)

                        Circle()
                            .fill(Color.greyC500)
                            .frame(width: 3, height: 3)

                        Text("2 hours ago")
                            .font(.labelMRegular)
                            .foregroundColor(.greyC500)
                    }

                    Divider()
                        .padding(.vertical, FSSpacing.xs16)

                    // Article body
                    VStack(alignment: .leading, spacing: FSSpacing.xs16) {
                        Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris.")
                            .font(.bodyMRegular)
                            .foregroundColor(.brandSlateBlack500)

                        Text("Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.")
                            .font(.bodyMRegular)
                            .foregroundColor(.brandSlateBlack500)

                        Text("Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.")
                            .font(.bodyMRegular)
                            .foregroundColor(.brandSlateBlack500)

                        Text("Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt.")
                            .font(.bodyMRegular)
                            .foregroundColor(.brandSlateBlack500)
                    }
                }
                .padding(.horizontal, FSSpacing.xs16)
                .padding(.top, FSSpacing.md32)

                // Recommendations section
                VStack(alignment: .leading, spacing: FSSpacing.xs16) {
                    Divider()
                        .padding(.vertical, FSSpacing.md32)

                    Text("Recommended for you")
                        .font(.headingM)
                        .foregroundColor(.brandSlateBlack500)
                        .padding(.horizontal, FSSpacing.xs16)

                    // 10 recommended articles
                    VStack(spacing: FSSpacing.xs16) {
                        ForEach(MockNewsData.recommendedArticles.prefix(10)) { recommendedArticle in
                            NavigationLink(destination: ArticleDetailView(article: recommendedArticle)) {
                                FSNewsCard(
                                    imageName: recommendedArticle.imageName,
                                    title: recommendedArticle.title,
                                    isSponsored: recommendedArticle.isSponsored,
                                    isFeatured: false
                                )
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal, FSSpacing.xs16)

                            if recommendedArticle.id != MockNewsData.recommendedArticles.prefix(10).last?.id {
                                Divider()
                                    .padding(.horizontal, FSSpacing.xs16)
                            }
                        }
                    }
                }

                // Bottom spacing
                Color.clear.frame(height: FSSpacing.xl)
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
