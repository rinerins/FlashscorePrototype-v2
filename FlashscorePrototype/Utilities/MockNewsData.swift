//
//  MockNewsData.swift
//  FlashscorePrototype
//
//  Mock news articles for prototyping
//

import Foundation

// MARK: - News Category

enum NewsCategory: String, Codable {
    case all = "ALL"
    case football = "FOOTBALL"
    case tennis = "TENNIS"
    case womensWorldCup = "WOMEN'S WORLD CUP"
}

// MARK: - News Article Model

struct NewsArticle: Identifiable, Codable, Hashable {
    let id: UUID
    let title: String
    let imageName: String
    let category: NewsCategory
    let isSponsored: Bool
    let isFeatured: Bool

    init(
        id: UUID = UUID(),
        title: String,
        imageName: String,
        category: NewsCategory,
        isSponsored: Bool = false,
        isFeatured: Bool = false
    ) {
        self.id = id
        self.title = title
        self.imageName = imageName
        self.category = category
        self.isSponsored = isSponsored
        self.isFeatured = isFeatured
    }
}

// MARK: - Mock Data

struct MockNewsData {
    static let articles: [NewsArticle] = [
        // Featured article - Women's World Cup
        NewsArticle(
            title: "'We know how to win finals': England's Bronze targets World Cup gold",
            imageName: "Placeholders/Logo",
            category: .womensWorldCup,
            isSponsored: true,
            isFeatured: true
        ),

        // Football news
        NewsArticle(
            title: "Lionel Messi scores stunning stoppage-time winner on Inter Miami debut",
            imageName: "Placeholders/Logo",
            category: .football
        ),

        NewsArticle(
            title: "Transfer News LIVE: Al-Nassr pouncing on Laporta, Neymar completes move to Al Hilal",
            imageName: "Placeholders/Logo",
            category: .football
        ),

        NewsArticle(
            title: "Pogacar wins 20th stage of Tour de France but Vingegaard poised to claim title",
            imageName: "Placeholders/Logo",
            category: .all
        ),

        // Tennis news
        NewsArticle(
            title: "Djokovic defeats Alcaraz in thrilling Wimbledon final",
            imageName: "Placeholders/Logo",
            category: .tennis
        ),

        NewsArticle(
            title: "Williams sisters announce doubles return",
            imageName: "Placeholders/Logo",
            category: .tennis
        ),

        // More football
        NewsArticle(
            title: "Manchester City complete treble with Champions League victory",
            imageName: "Placeholders/Logo",
            category: .football
        ),

        NewsArticle(
            title: "Real Madrid sign Bellingham in record deal",
            imageName: "Placeholders/Logo",
            category: .football
        ),

        NewsArticle(
            title: "Arsenal extend unbeaten run with north London derby victory",
            imageName: "Placeholders/Logo",
            category: .football
        ),

        NewsArticle(
            title: "Serena Williams confirms retirement after US Open",
            imageName: "Placeholders/Logo",
            category: .tennis
        )
    ]

    static func articles(for category: NewsCategory) -> [NewsArticle] {
        if category == .all {
            return articles
        }
        return articles.filter { $0.category == category }
    }

    static let recommendedArticles: [NewsArticle] = [
        NewsArticle(
            title: "Barcelona announces new signing from Premier League",
            imageName: "Placeholders/Logo",
            category: .football
        ),
        NewsArticle(
            title: "Champions League draw: Key matchups revealed",
            imageName: "Placeholders/Logo",
            category: .football
        ),
        NewsArticle(
            title: "Nadal makes stunning comeback at French Open",
            imageName: "Placeholders/Logo",
            category: .tennis
        ),
        NewsArticle(
            title: "Bayern Munich dominate Bundesliga opener",
            imageName: "Placeholders/Logo",
            category: .football
        ),
        NewsArticle(
            title: "US Open: Surprising upsets in opening rounds",
            imageName: "Placeholders/Logo",
            category: .tennis
        ),
        NewsArticle(
            title: "Liverpool sign midfielder in £100m deal",
            imageName: "Placeholders/Logo",
            category: .football
        ),
        NewsArticle(
            title: "Federer announces farewell tour dates",
            imageName: "Placeholders/Logo",
            category: .tennis
        ),
        NewsArticle(
            title: "PSG unveil new star-studded lineup",
            imageName: "Placeholders/Logo",
            category: .football
        ),
        NewsArticle(
            title: "Women's tennis reaches new popularity peak",
            imageName: "Placeholders/Logo",
            category: .tennis
        ),
        NewsArticle(
            title: "Juventus rebuild continues with Serie A victory",
            imageName: "Placeholders/Logo",
            category: .football
        )
    ]
}
