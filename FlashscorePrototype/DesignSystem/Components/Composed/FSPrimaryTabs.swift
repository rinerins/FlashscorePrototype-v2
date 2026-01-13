//
//  FSPrimaryTabs.swift
//  FlashscorePrototype
//
//  Component: Primary tabs container with horizontal scrolling
//  Category: Composed
//  Figma Node ID: 190:11819 🔑 PRIMARY KEY
//  Figma Component: "Tabs/Primary"
//  SwiftUI Name: FSPrimaryTabs ✅ (Correct naming - matches FSTabsPrimary)
//
//  Props:
//  - tabs: [TabItem] - Array of tab items with title and optional hasMore
//  - selectedIndex: Binding<Int> - Currently selected tab index
//  - showSeparator: Bool - Whether to show bottom separator line
//  - onTabTap: (Int) -> Void - Callback when tab is tapped
//
//  Composes: FSTabItem (primitive)
//

import SwiftUI

/// FlashScore primary tabs component
/// Displays a horizontal scrollable list of primary tab items
struct FSPrimaryTabs: View {

    // MARK: - Tab Item Model

    struct TabItem: Identifiable {
        let id = UUID()
        let title: String
        let hasMore: Bool

        init(title: String, hasMore: Bool = false) {
            self.title = title
            self.hasMore = hasMore
        }
    }

    // MARK: - Properties

    let tabs: [TabItem]
    @Binding var selectedIndex: Int
    let showSeparator: Bool
    let onTabTap: (Int) -> Void

    // MARK: - Constants

    private let horizontalPadding: CGFloat = 16
    private let verticalPaddingTop: CGFloat = 17
    private let tabSpacing: CGFloat = 28

    // MARK: - Initialization

    init(
        tabs: [TabItem],
        selectedIndex: Binding<Int>,
        showSeparator: Bool = true,
        onTabTap: @escaping (Int) -> Void = { _ in }
    ) {
        self.tabs = tabs
        self._selectedIndex = selectedIndex
        self.showSeparator = showSeparator
        self.onTabTap = onTabTap
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Tabs container with horizontal scroll
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: tabSpacing) {
                    ForEach(Array(tabs.enumerated()), id: \.element.id) { index, tab in
                        FSTabItem(
                            title: tab.title,
                            isActive: selectedIndex == index,
                            hasMore: tab.hasMore
                        ) {
                            selectedIndex = index
                            onTabTap(index)
                        }
                    }
                }
                .padding(.horizontal, horizontalPadding)
                .padding(.top, verticalPaddingTop)
            }
            .background(Color.white)

            // Separator
            if showSeparator {
                Divider()
                    .background(Color.greyA300)
            }
        }
        .background(Color.white)
    }
}

// MARK: - Preview

#Preview("Primary Tabs - Basic") {
    struct BasicPreview: View {
        @State private var selectedTab = 0

        let tabs = [
            FSPrimaryTabs.TabItem(title: "Item"),
            FSPrimaryTabs.TabItem(title: "Item"),
            FSPrimaryTabs.TabItem(title: "Item"),
            FSPrimaryTabs.TabItem(title: "Item"),
            FSPrimaryTabs.TabItem(title: "Item")
        ]

        var body: some View {
            VStack(spacing: 0) {
                FSPrimaryTabs(
                    tabs: tabs,
                    selectedIndex: $selectedTab
                )

                Text("Selected: Tab \(selectedTab + 1)")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.greyA200)
            }
        }
    }

    return BasicPreview()
}

#Preview("Primary Tabs - Match Detail") {
    struct MatchDetailPreview: View {
        @State private var selectedTab = 0

        let tabs = [
            FSPrimaryTabs.TabItem(title: "Summary"),
            FSPrimaryTabs.TabItem(title: "Stats"),
            FSPrimaryTabs.TabItem(title: "Lineup"),
            FSPrimaryTabs.TabItem(title: "H2H"),
            FSPrimaryTabs.TabItem(title: "Table"),
            FSPrimaryTabs.TabItem(title: "More", hasMore: true)
        ]

        var body: some View {
            VStack(spacing: 0) {
                FSPrimaryTabs(
                    tabs: tabs,
                    selectedIndex: $selectedTab
                ) { index in
                    print("Tab \(index) tapped: \(tabs[index].title)")
                }

                // Content
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text(tabs[selectedTab].title)
                            .font(.headingL)
                            .foregroundColor(.brandSlateBlack500)

                        Text("This is the content for the \(tabs[selectedTab].title) tab.")
                            .font(.bodyMRegular)
                            .foregroundColor(.greyC500)

                        Spacer()
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .background(Color.greyA200)
            }
        }
    }

    return MatchDetailPreview()
}

#Preview("Primary Tabs - Many Items (Scrollable)") {
    struct ScrollablePreview: View {
        @State private var selectedTab = 0

        let tabs = [
            FSPrimaryTabs.TabItem(title: "Summary"),
            FSPrimaryTabs.TabItem(title: "Stats"),
            FSPrimaryTabs.TabItem(title: "Lineup"),
            FSPrimaryTabs.TabItem(title: "H2H"),
            FSPrimaryTabs.TabItem(title: "Table"),
            FSPrimaryTabs.TabItem(title: "News"),
            FSPrimaryTabs.TabItem(title: "Videos"),
            FSPrimaryTabs.TabItem(title: "Odds"),
            FSPrimaryTabs.TabItem(title: "Standings"),
            FSPrimaryTabs.TabItem(title: "Tracker"),
            FSPrimaryTabs.TabItem(title: "Players"),
            FSPrimaryTabs.TabItem(title: "Teams"),
            FSPrimaryTabs.TabItem(title: "Venues"),
            FSPrimaryTabs.TabItem(title: "Seasons"),
            FSPrimaryTabs.TabItem(title: "Archive"),
            FSPrimaryTabs.TabItem(title: "More", hasMore: true)
        ]

        var body: some View {
            VStack(spacing: 0) {
                FSPrimaryTabs(
                    tabs: tabs,
                    selectedIndex: $selectedTab
                )

                Text("Selected: \(tabs[selectedTab].title)")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.greyA200)
            }
        }
    }

    return ScrollablePreview()
}

#Preview("Primary Tabs - No Separator") {
    struct NoSeparatorPreview: View {
        @State private var selectedTab = 0

        let tabs = [
            FSPrimaryTabs.TabItem(title: "All"),
            FSPrimaryTabs.TabItem(title: "Live"),
            FSPrimaryTabs.TabItem(title: "Upcoming"),
            FSPrimaryTabs.TabItem(title: "Finished")
        ]

        var body: some View {
            VStack(spacing: 0) {
                FSPrimaryTabs(
                    tabs: tabs,
                    selectedIndex: $selectedTab,
                    showSeparator: false
                )

                Text("Selected: \(tabs[selectedTab].title)")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.greyA200)
            }
        }
    }

    return NoSeparatorPreview()
}

#Preview("Primary Tabs - With Dropdown") {
    struct DropdownPreview: View {
        @State private var selectedTab = 0
        @State private var showSheet = false

        let tabs = [
            FSPrimaryTabs.TabItem(title: "All"),
            FSPrimaryTabs.TabItem(title: "Results", hasMore: true),
            FSPrimaryTabs.TabItem(title: "Fixtures"),
            FSPrimaryTabs.TabItem(title: "Tables")
        ]

        var body: some View {
            VStack(spacing: 0) {
                FSPrimaryTabs(
                    tabs: tabs,
                    selectedIndex: $selectedTab
                ) { index in
                    if tabs[index].hasMore {
                        showSheet = true
                    }
                }

                Text("Selected: \(tabs[selectedTab].title)")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.greyA200)
            }
            .sheet(isPresented: $showSheet) {
                VStack(spacing: 16) {
                    Text("More Options")
                        .font(.headingL)

                    Button("Option 1") { showSheet = false }
                    Button("Option 2") { showSheet = false }
                    Button("Cancel") { showSheet = false }
                }
                .padding()
            }
        }
    }

    return DropdownPreview()
}
