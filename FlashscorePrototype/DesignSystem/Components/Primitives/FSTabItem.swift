//
//  FSTabItem.swift
//  FlashscorePrototype
//
//  Component: Primary tab item with underline indicator
//  Category: Primitive
//  Figma Node ID: 13:2887 🔑 PRIMARY KEY
//  Figma Component: "Tabs/Primary/Item"
//  SwiftUI Name: FSTabItem ✅ (Correct naming)
//
//  Props:
//  - title: String - The tab title text
//  - isActive: Bool - Whether the tab is currently active
//  - hasMore: Bool - Whether to show a dropdown icon
//  - action: () -> Void - Action when tab is tapped
//
//  Variants:
//  - Active=False, More=False: Default inactive state
//  - Active=True, More=False: Active state with red underline
//  - Active=False, More=True: Inactive with dropdown icon
//  - Active=True, More=True: Active with dropdown icon and red underline
//

import SwiftUI

/// FlashScore primary tab item component
/// Displays a tab with title and optional dropdown indicator
struct FSTabItem: View {

    // MARK: - Properties

    let title: String
    let isActive: Bool
    let hasMore: Bool
    let action: () -> Void

    // MARK: - Constants

    private let titleGap: CGFloat = 14
    private let contentGap: CGFloat = 8
    private let underlineHeight: CGFloat = 4
    private let underlineCornerRadius: CGFloat = 2
    private let dropdownSize: CGFloat = 12

    // MARK: - Computed Properties

    private var titleColor: Color {
        isActive ? .brandRed500 : .greyC500
    }

    private var underlineColor: Color {
        isActive ? .brandRed500 : .clear
    }

    // MARK: - Initialization

    init(
        title: String,
        isActive: Bool = false,
        hasMore: Bool = false,
        action: @escaping () -> Void = {}
    ) {
        self.title = title
        self.isActive = isActive
        self.hasMore = hasMore
        self.action = action
    }

    // MARK: - Body

    var body: some View {
        Button(action: action) {
            VStack(spacing: titleGap) {
                // Content + Action (title and optional dropdown)
                HStack(spacing: contentGap) {
                    Text(title.uppercased())
                        .font(.overline2Bold)  // 12pt bold, uppercase
                        .foregroundColor(titleColor)
                        .lineLimit(1)

                    if hasMore {
                        dropdownIcon
                    }
                }

                // Active underline
                Rectangle()
                    .fill(underlineColor)
                    .frame(height: underlineHeight)
                    .cornerRadius(underlineCornerRadius)
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Subviews

    private var dropdownIcon: some View {
        Image(systemName: "chevron.down")
            .font(.system(size: dropdownSize, weight: .semibold))
            .foregroundColor(titleColor)
            .frame(width: dropdownSize, height: dropdownSize)
    }
}

// MARK: - Preview

#Preview("Tab Item - All Variants") {
    VStack(spacing: 32) {
        VStack(alignment: .leading, spacing: 16) {
            Text("Inactive States")
                .font(.caption)
                .foregroundColor(.secondary)

            HStack(spacing: 24) {
                VStack {
                    FSTabItem(
                        title: "Výsledky",
                        isActive: false,
                        hasMore: false
                    )
                    .frame(width: 100)

                    Text("Active=False\nMore=False")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                }

                VStack {
                    FSTabItem(
                        title: "Výsledky",
                        isActive: false,
                        hasMore: true
                    )
                    .frame(width: 100)

                    Text("Active=False\nMore=True")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                }
            }
        }

        Divider()

        VStack(alignment: .leading, spacing: 16) {
            Text("Active States")
                .font(.caption)
                .foregroundColor(.secondary)

            HStack(spacing: 24) {
                VStack {
                    FSTabItem(
                        title: "Výsledky",
                        isActive: true,
                        hasMore: false
                    )
                    .frame(width: 100)

                    Text("Active=True\nMore=False")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                }

                VStack {
                    FSTabItem(
                        title: "Výsledky",
                        isActive: true,
                        hasMore: true
                    )
                    .frame(width: 100)

                    Text("Active=True\nMore=True")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                }
            }
        }
    }
    .padding()
    .background(Color.greyA200)
}

#Preview("Tab Item - Interactive") {
    struct InteractivePreview: View {
        @State private var selectedTab = 0
        @State private var showMoreSheet = false

        let tabs = ["Summary", "Výsledky", "Stats", "Lineup"]

        var body: some View {
            VStack(spacing: 24) {
                Text("Selected: \(tabs[selectedTab])")
                    .font(.headline)

                HStack(spacing: 16) {
                    ForEach(tabs.indices, id: \.self) { index in
                        FSTabItem(
                            title: tabs[index],
                            isActive: selectedTab == index,
                            hasMore: index == 1  // Only second tab has dropdown
                        ) {
                            if index == 1 {
                                showMoreSheet = true
                            } else {
                                selectedTab = index
                            }
                        }
                        .frame(minWidth: 80)
                    }
                }
                .padding()
            }
            .background(Color.greyA200)
            .sheet(isPresented: $showMoreSheet) {
                VStack(spacing: 16) {
                    Text("More Options")
                        .font(.headline)

                    Button("Option 1") {
                        showMoreSheet = false
                    }
                    Button("Option 2") {
                        showMoreSheet = false
                    }
                    Button("Cancel") {
                        showMoreSheet = false
                    }
                }
                .padding()
            }
        }
    }

    return InteractivePreview()
}

#Preview("Tab Item - Match Detail Tabs") {
    struct MatchDetailTabsPreview: View {
        @State private var selectedTab = 0

        let tabs = [
            ("Summary", false),
            ("Stats", false),
            ("Lineup", false),
            ("H2H", false),
            ("More", true)
        ]

        var body: some View {
            VStack(spacing: 0) {
                // Tabs
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 0) {
                        ForEach(tabs.indices, id: \.self) { index in
                            FSTabItem(
                                title: tabs[index].0,
                                isActive: selectedTab == index,
                                hasMore: tabs[index].1
                            ) {
                                selectedTab = index
                            }
                            .frame(minWidth: 80)
                        }
                    }
                    .padding(.horizontal)
                }
                .background(Color.white)

                Divider()

                // Content
                Text("\(tabs[selectedTab].0) Content")
                    .font(.title3)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.greyA200)
            }
        }
    }

    return MatchDetailTabsPreview()
}

#Preview("Tab Item - English Titles") {
    VStack(spacing: 32) {
        HStack(spacing: 16) {
            FSTabItem(
                title: "Results",
                isActive: false,
                hasMore: false
            )
            .frame(width: 100)

            FSTabItem(
                title: "Results",
                isActive: false,
                hasMore: true
            )
            .frame(width: 100)
        }

        HStack(spacing: 16) {
            FSTabItem(
                title: "Results",
                isActive: true,
                hasMore: false
            )
            .frame(width: 100)

            FSTabItem(
                title: "Results",
                isActive: true,
                hasMore: true
            )
            .frame(width: 100)
        }
    }
    .padding()
    .background(Color.greyA200)
}
