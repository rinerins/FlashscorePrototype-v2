//
//  FSSecondaryTabItem.swift
//  FlashscorePrototype
//
//  Component: Secondary tab item for sub-navigation
//  Category: Primitive
//  Figma Node ID: 13:2895 🔑 PRIMARY KEY
//  Figma Component: "Tabs/Secondary/Item"
//  SwiftUI Name: FSSecondaryTabItem ✅ (Correct naming)
//

import SwiftUI

/// FlashScore secondary tab item component
struct FSSecondaryTabItem: View {

    // MARK: - Properties

    let title: String
    let isActive: Bool
    let badgeCount: Int?
    let action: () -> Void

    // MARK: - Constants

    private let padding: CGFloat = 8
    private let cornerRadius: CGFloat = 8

    // MARK: - Computed Properties

    private var backgroundColor: Color {
        isActive ? .brandRed500 : .chalkWhite500
    }

    private var textColor: Color {
        isActive ? .white : .greyC500
    }

    private var badgeBackgroundColor: Color {
        isActive ? .white : .brandRed500
    }

    private var badgeTextColor: Color {
        isActive ? .brandSlateBlack500 : .white
    }

    // MARK: - Initialization

    init(
        title: String,
        isActive: Bool = false,
        badgeCount: Int? = nil,
        action: @escaping () -> Void = {}
    ) {
        self.title = title
        self.isActive = isActive
        self.badgeCount = badgeCount
        self.action = action
    }

    // MARK: - Body

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Text(title.uppercased())
                    .font(.labelLBold)  // 12pt bold
                    .foregroundColor(textColor)
                    .lineLimit(1)

                if let count = badgeCount, count > 0 {
                    Text("\(count)")
                        .font(.labelMBold)  // 10pt bold
                        .foregroundColor(badgeTextColor)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 1)
                        .background(badgeBackgroundColor)
                        .cornerRadius(4)
                }
            }
            .padding(padding)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview

#Preview("Secondary Tab Item - States") {
    VStack(alignment: .leading, spacing: 24) {
        VStack(alignment: .leading, spacing: 12) {
            Text("Inactive State")
                .font(.caption)
                .foregroundColor(.secondary)

            HStack(spacing: 8) {
                FSSecondaryTabItem(
                    title: "Item",
                    isActive: false
                )

                FSSecondaryTabItem(
                    title: "With Badge",
                    isActive: false,
                    badgeCount: 5
                )
            }
        }

        Divider()

        VStack(alignment: .leading, spacing: 12) {
            Text("Active State")
                .font(.caption)
                .foregroundColor(.secondary)

            HStack(spacing: 8) {
                FSSecondaryTabItem(
                    title: "Item",
                    isActive: true
                )

                FSSecondaryTabItem(
                    title: "With Badge",
                    isActive: true,
                    badgeCount: 3
                )
            }
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Secondary Tab Item - Interactive") {
    struct InteractivePreview: View {
        @State private var selectedTab = 0

        var body: some View {
            VStack(spacing: 24) {
                Text("Selected: Tab \(selectedTab + 1)")
                    .font(.headline)

                HStack(spacing: 8) {
                    FSSecondaryTabItem(
                        title: "All",
                        isActive: selectedTab == 0,
                        badgeCount: 12
                    ) {
                        selectedTab = 0
                    }

                    FSSecondaryTabItem(
                        title: "Live",
                        isActive: selectedTab == 1,
                        badgeCount: 5
                    ) {
                        selectedTab = 1
                    }

                    FSSecondaryTabItem(
                        title: "Finished",
                        isActive: selectedTab == 2
                    ) {
                        selectedTab = 2
                    }
                }
            }
            .padding()
        }
    }

    return InteractivePreview()
}

#Preview("Secondary Tab Item - Match Tabs") {
    struct MatchTabsPreview: View {
        @State private var selectedTab = 0

        let tabs = [
            ("Summary", 0),
            ("Stats", 0),
            ("Lineup", 0),
            ("H2H", 0),
            ("Table", 0)
        ]

        var body: some View {
            VStack(alignment: .leading, spacing: 16) {
                Text("Match Detail Tabs")
                    .font(.headline)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(tabs.indices, id: \.self) { index in
                            FSSecondaryTabItem(
                                title: tabs[index].0,
                                isActive: selectedTab == index,
                                badgeCount: tabs[index].1 > 0 ? tabs[index].1 : nil
                            ) {
                                selectedTab = index
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                Divider()

                Text("Content for \(tabs[selectedTab].0)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
            }
        }
    }

    return MatchTabsPreview()
}

#Preview("Secondary Tab Item - League Tabs") {
    struct LeagueTabsPreview: View {
        @State private var selectedTab = 0

        let leagues = [
            ("Premier League", 15),
            ("La Liga", 8),
            ("Serie A", 12),
            ("Bundesliga", 6),
            ("Ligue 1", 4)
        ]

        var body: some View {
            VStack(alignment: .leading, spacing: 16) {
                Text("League Filter Tabs")
                    .font(.headline)
                    .padding(.horizontal)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(leagues.indices, id: \.self) { index in
                            FSSecondaryTabItem(
                                title: leagues[index].0,
                                isActive: selectedTab == index,
                                badgeCount: leagues[index].1
                            ) {
                                selectedTab = index
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                Divider()

                VStack(alignment: .leading, spacing: 12) {
                    Text("\(leagues[selectedTab].0) Matches")
                        .font(.subheadline)
                        .fontWeight(.semibold)

                    Text("\(leagues[selectedTab].1) matches available")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }
        }
    }

    return LeagueTabsPreview()
}

#Preview("Secondary Tab Item - Competition Filter") {
    struct CompetitionFilterPreview: View {
        @State private var selectedFilter = 0

        let filters = [
            ("All", 47),
            ("Live", 8),
            ("Upcoming", 24),
            ("Finished", 15)
        ]

        var body: some View {
            VStack(spacing: 0) {
                // Header
                FSHeadersListSection(
                    title: "Matches",
                    showLiveBadge: true
                )

                // Filter tabs
                HStack(spacing: 8) {
                    ForEach(filters.indices, id: \.self) { index in
                        FSSecondaryTabItem(
                            title: filters[index].0,
                            isActive: selectedFilter == index,
                            badgeCount: filters[index].1
                        ) {
                            selectedFilter = index
                        }
                    }
                }
                .padding()
                .background(Color(.systemBackground))

                Divider()

                // Content
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(0..<3) { _ in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Manchester United")
                                Text("Liverpool")
                            }
                            .font(.subheadline)

                            Spacer()

                            if selectedFilter == 1 {
                                Text("LIVE")
                                    .font(.caption2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.brandRed500)
                            } else if selectedFilter == 2 {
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
            .background(Color(.systemGroupedBackground))
        }
    }

    return CompetitionFilterPreview()
}
