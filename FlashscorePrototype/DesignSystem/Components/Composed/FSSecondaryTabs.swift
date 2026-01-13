//
//  FSSecondaryTabs.swift
//  FlashscorePrototype
//
//  Component: Secondary tabs navigation container
//  Category: Composed
//  Figma Node ID: 13:3406 🔑 PRIMARY KEY
//  Figma Component: "Tabs/Secondary"
//  SwiftUI Name: FSSecondaryTabs ✅ (Correct naming - matches FSTabsSecondary)
//

import SwiftUI

/// FlashScore secondary tabs navigation component
struct FSSecondaryTabs: View {

    // MARK: - Tab Item

    struct TabItem: Identifiable {
        let id = UUID()
        let title: String
        let badgeCount: Int?

        init(title: String, badgeCount: Int? = nil) {
            self.title = title
            self.badgeCount = badgeCount
        }
    }

    // MARK: - Properties

    let tabs: [TabItem]
    @Binding var selectedIndex: Int
    let showFilterButton: Bool
    let onFilterTap: (() -> Void)?

    // MARK: - Constants

    private let padding: CGFloat = 16
    private let spacing: CGFloat = 8
    private let favoriteSpacing: CGFloat = 12

    // MARK: - Initialization

    /// Initialize with tab items
    /// - Parameters:
    ///   - tabs: Array of tab items
    ///   - selectedIndex: Binding to selected tab index
    ///   - showFilterButton: Whether to show filter icon (for favorite/2-tab layout)
    ///   - onFilterTap: Action when filter button is tapped
    init(
        tabs: [TabItem],
        selectedIndex: Binding<Int>,
        showFilterButton: Bool = false,
        onFilterTap: (() -> Void)? = nil
    ) {
        self.tabs = tabs
        self._selectedIndex = selectedIndex
        self.showFilterButton = showFilterButton
        self.onFilterTap = onFilterTap
    }

    /// Convenience initializer with string array
    /// - Parameters:
    ///   - titles: Array of tab titles
    ///   - selectedIndex: Binding to selected tab index
    ///   - showFilterButton: Whether to show filter icon
    ///   - onFilterTap: Action when filter button is tapped
    init(
        titles: [String],
        selectedIndex: Binding<Int>,
        showFilterButton: Bool = false,
        onFilterTap: (() -> Void)? = nil
    ) {
        self.tabs = titles.map { TabItem(title: $0) }
        self._selectedIndex = selectedIndex
        self.showFilterButton = showFilterButton
        self.onFilterTap = onFilterTap
    }

    // MARK: - Body

    var body: some View {
        HStack(spacing: showFilterButton ? favoriteSpacing : spacing) {
            if showFilterButton && tabs.count <= 2 {
                // Favorite template - non-scrollable with filter button
                ForEach(tabs.indices, id: \.self) { index in
                    FSSecondaryTabItem(
                        title: tabs[index].title,
                        isActive: selectedIndex == index,
                        badgeCount: tabs[index].badgeCount
                    ) {
                        selectedIndex = index
                    }
                }

                Spacer(minLength: 0)

                Button(action: {
                    onFilterTap?()
                }) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 20, weight: .regular))
                        .foregroundColor(.brandSlateBlack500)
                }
            } else {
                // Default template - horizontally scrollable
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: spacing) {
                        ForEach(tabs.indices, id: \.self) { index in
                            FSSecondaryTabItem(
                                title: tabs[index].title,
                                isActive: selectedIndex == index,
                                badgeCount: tabs[index].badgeCount
                            ) {
                                selectedIndex = index
                            }
                        }
                    }
                }
            }
        }
        .padding(padding)
        .background(Color.white)
    }
}

// MARK: - Preview

#Preview("Secondary Tabs - Default Template") {
    struct DefaultPreview: View {
        @State private var selectedTab = 0

        var body: some View {
            VStack(spacing: 0) {
                FSSecondaryTabs(
                    tabs: [
                        .init(title: "Summary", badgeCount: nil),
                        .init(title: "Stats", badgeCount: nil),
                        .init(title: "Lineup", badgeCount: nil),
                        .init(title: "H2H", badgeCount: nil),
                        .init(title: "Table", badgeCount: nil),
                        .init(title: "News", badgeCount: 3),
                        .init(title: "Video", badgeCount: nil)
                    ],
                    selectedIndex: $selectedTab
                )

                Divider()

                Text("Content for Tab \(selectedTab + 1)")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }

    return DefaultPreview()
}

#Preview("Secondary Tabs - Favorite Template") {
    struct FavoritePreview: View {
        @State private var selectedTab = 0
        @State private var showFilter = false

        var body: some View {
            VStack(spacing: 0) {
                FSSecondaryTabs(
                    tabs: [
                        .init(title: "My Teams", badgeCount: 8),
                        .init(title: "All Teams", badgeCount: nil)
                    ],
                    selectedIndex: $selectedTab,
                    showFilterButton: true,
                    onFilterTap: {
                        showFilter = true
                    }
                )

                Divider()

                Text(selectedTab == 0 ? "My Favorite Teams" : "All Teams")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .alert("Filter Options", isPresented: $showFilter) {
                Button("OK") { }
            }
        }
    }

    return FavoritePreview()
}

#Preview("Secondary Tabs - Match Filters") {
    struct MatchFiltersPreview: View {
        @State private var selectedTab = 0

        var body: some View {
            VStack(spacing: 0) {
                FSHeadersListSection(
                    title: "Matches",
                    showLiveBadge: true
                )

                FSSecondaryTabs(
                    tabs: [
                        .init(title: "All", badgeCount: 47),
                        .init(title: "Live", badgeCount: 8),
                        .init(title: "Upcoming", badgeCount: 24),
                        .init(title: "Finished", badgeCount: 15)
                    ],
                    selectedIndex: $selectedTab
                )

                Divider()

                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(0..<5) { _ in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Manchester United")
                                    Text("Liverpool")
                                }
                                .font(.subheadline)

                                Spacer()

                                if selectedTab == 1 {
                                    Text("LIVE")
                                        .font(.caption2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.brandRed500)
                                } else if selectedTab == 2 {
                                    Text("18:00")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                } else {
                                    VStack(alignment: .trailing, spacing: 4) {
                                        Text("2")
                                        Text("1")
                                    }
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                }
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        }
                    }
                    .padding()
                }
            }
            .background(Color(.systemGroupedBackground))
        }
    }

    return MatchFiltersPreview()
}

#Preview("Secondary Tabs - League Filters") {
    struct LeagueFiltersPreview: View {
        @State private var selectedTab = 0

        var body: some View {
            VStack(spacing: 0) {
                FSHeadersListSection(
                    title: "Leagues",
                    trailingContent: .label("VIEW ALL")
                )

                FSSecondaryTabs(
                    tabs: [
                        .init(title: "Premier League", badgeCount: 15),
                        .init(title: "La Liga", badgeCount: 8),
                        .init(title: "Serie A", badgeCount: 12),
                        .init(title: "Bundesliga", badgeCount: 6),
                        .init(title: "Ligue 1", badgeCount: 4),
                        .init(title: "Champions League", badgeCount: 10)
                    ],
                    selectedIndex: $selectedTab
                )

                Divider()

                VStack(alignment: .leading, spacing: 12) {
                    Text("\(["Premier League", "La Liga", "Serie A", "Bundesliga", "Ligue 1", "Champions League"][selectedTab])")
                        .font(.headline)

                    Text("Showing matches from this competition")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }
            .background(Color(.systemGroupedBackground))
        }
    }

    return LeagueFiltersPreview()
}

#Preview("Secondary Tabs - String Array Init") {
    struct StringArrayPreview: View {
        @State private var selectedTab = 0

        var body: some View {
            VStack(spacing: 0) {
                // Using simple string array
                FSSecondaryTabs(
                    titles: ["Summary", "Stats", "Lineup", "H2H", "Table"],
                    selectedIndex: $selectedTab
                )

                Divider()

                Text("Selected: \(["Summary", "Stats", "Lineup", "H2H", "Table"][selectedTab])")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }

    return StringArrayPreview()
}

#Preview("Secondary Tabs - With Section Headers") {
    struct SectionHeadersPreview: View {
        @State private var matchFilter = 0
        @State private var favoriteFilter = 0

        var body: some View {
            VStack(spacing: 0) {
                // Matches section
                FSHeadersListSection(
                    title: "Matches",
                    flag: .england,
                    showLiveBadge: true,
                    trailingContent: .label("VIEW ALL")
                )

                FSSecondaryTabs(
                    tabs: [
                        .init(title: "All", badgeCount: 20),
                        .init(title: "Live", badgeCount: 5),
                        .init(title: "Finished", badgeCount: 15)
                    ],
                    selectedIndex: $matchFilter
                )

                Divider()

                Color.white.frame(height: 100)

                // Favorites section
                FSHeadersListSection(
                    title: "My Favorites",
                    type: .pinned,
                    trailingContent: .label("MANAGE")
                )

                FSSecondaryTabs(
                    tabs: [
                        .init(title: "Teams", badgeCount: 8),
                        .init(title: "Players", badgeCount: 12)
                    ],
                    selectedIndex: $favoriteFilter,
                    showFilterButton: true,
                    onFilterTap: {
                        print("Filter tapped")
                    }
                )

                Divider()

                Color.white.frame(height: 100)
            }
            .background(Color(.systemGroupedBackground))
        }
    }

    return SectionHeadersPreview()
}
