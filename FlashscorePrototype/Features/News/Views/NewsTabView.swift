//
//  NewsTabView.swift
//  FlashscorePrototype
//
//  Feature: News tab - Latest sports news and articles
//

import SwiftUI

struct NewsTabView: View {
    @State private var selectedCategory: NewsCategory = .all
    @State private var selectedSport = "Football"
    @State private var showSportPicker = false

    private var filteredArticles: [NewsArticle] {
        MockNewsData.articles(for: selectedCategory)
    }

    private var featuredArticle: NewsArticle? {
        filteredArticles.first { $0.isFeatured }
    }

    private var regularArticles: [NewsArticle] {
        filteredArticles.filter { !$0.isFeatured }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: FSSpacing.xs16) {

                    // Category tabs
                    FSCategoryTabs(
                        categories: NewsCategory.allCases,
                        selectedCategory: $selectedCategory
                    )

                    // Top News section
                    if let featured = featuredArticle {
                        VStack(alignment: .leading, spacing: FSSpacing.xs16) {
                            Text("Top News")
                                .font(.headingM)
                                .foregroundColor(.brandSlateBlack500)
                                .padding(.horizontal, FSSpacing.xs16)

                            NavigationLink(destination: ArticleDetailView(article: featured)) {
                                FSNewsCard(
                                    imageName: featured.imageName,
                                    title: featured.title,
                                    isSponsored: featured.isSponsored,
                                    isFeatured: true
                                )
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal, FSSpacing.xs16)
                        }
                    }

                    // Regular news list
                    VStack(spacing: FSSpacing.xs16) {
                        ForEach(regularArticles) { article in
                            NavigationLink(destination: ArticleDetailView(article: article)) {
                                FSNewsCard(
                                    imageName: article.imageName,
                                    title: article.title,
                                    isSponsored: article.isSponsored,
                                    isFeatured: false
                                )
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal, FSSpacing.xs16)

                            if article.id != regularArticles.last?.id {
                                Divider()
                                    .padding(.horizontal, FSSpacing.xs16)
                            }
                        }
                    }

                    // Bottom spacing
                    Color.clear.frame(height: FSSpacing.xl)
                }
                .padding(.top, FSSpacing.xxs8)
            }
            .background(Color.white)
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showSportPicker) {
                SportPickerView(selectedSport: $selectedSport)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    HStack(spacing: 8) {
                        Image("flashscore-symbol-positive")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 24)
                        Text("News")
                            .font(.headingL)
                    }
                }

                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(FSIconName.settings)
                            .resizable()
                            .frame(width: 20, height: 20)
                    }
                }
            }
        }
    }
}

#Preview {
    NewsTabView()
}
