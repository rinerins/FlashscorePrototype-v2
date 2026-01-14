//
//  FSMatchInformationRowWidget.swift
//  FlashscorePrototype
//
//  Component: Match information widget displaying venue, referee, capacity, and attendance
//  Category: Widget
//  Figma Node ID: 14762:154668 🔑 PRIMARY KEY
//  Figma Component: "Match/InformationRow/Widget"
//  SwiftUI Name: FSMatchInformationRowWidget ✅ (Correct naming)
//
//  Props:
//  - rows: [InformationRow] - Array of information rows to display
//  - showSeparator: Bool - Show bottom divider line
//
//  Composition:
//  - Uses FSHeadersListSection (node-id 435:23036) for "Match information" header
//  - Uses FSIconContainer for row icons (16x16)
//
//  Notes:
//  - Displays match metadata in structured rows
//  - Each row has icon, label, value, and optional flag
//  - Values are right-aligned
//  - Supports multiple referees in single row
//
//  TODO: Add missing icon assets to Assets.xcassets:
//  - Stadium/venue icon (16x16 SVG) - Currently using placeholder "action-navigation-news"
//  - Capacity icon (16x16 SVG) - Currently using placeholder "action-state-gift"
//  - Attendance/spectators icon (16x16 SVG) - Currently using placeholder "action-state-gift"
//

import SwiftUI

/// FlashScore match information widget component
/// Displays venue, referee, capacity, and attendance information
struct FSMatchInformationRowWidget: View {

    // MARK: - Information Row Type

    enum InformationRow: Identifiable {
        case referee(name: String, flagName: String?)
        case referees(referees: [(name: String, flagName: String?)])
        case venue(name: String, city: String?)
        case capacity(value: String)
        case attendance(value: String)

        var id: String {
            switch self {
            case .referee(let name, _):
                return "referee-\(name)"
            case .referees:
                return "referees"
            case .venue(let name, _):
                return "venue-\(name)"
            case .capacity(let value):
                return "capacity-\(value)"
            case .attendance(let value):
                return "attendance-\(value)"
            }
        }

        var icon: String {
            switch self {
            case .referee, .referees:
                return "incidents-whistle"
            case .venue:
                return "other-venue" // TODO: Replace with actual stadium/venue icon when available
            case .capacity:
                return "other-people" // TODO: Replace with actual capacity icon when available
            case .attendance:
                return "settings-tickets" // TODO: Replace with actual attendance/spectators icon when available
            }
        }

        var label: String {
            switch self {
            case .referee, .referees:
                return "Referee"
            case .venue:
                return "Venue"
            case .capacity:
                return "Capacity"
            case .attendance:
                return "Attendance"
            }
        }
    }

    // MARK: - Properties

    let rows: [InformationRow]
    let showSeparator: Bool

    // MARK: - Constants

    private let horizontalPadding: CGFloat = 16
    private let rowSpacing: CGFloat = 12
    private let contentGap: CGFloat = 12
    private let leftContentGap: CGFloat = 8
    private let valueGap: CGFloat = 4
    private let flagWidth: CGFloat = 20
    private let flagHeight: CGFloat = 13.33

    // MARK: - Initialization

    init(
        rows: [InformationRow],
        showSeparator: Bool = true
    ) {
        self.rows = rows
        self.showSeparator = showSeparator
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            // Header
            FSHeadersListSection(title: "Match information")

            // Information rows
            VStack(spacing: rowSpacing) {
                ForEach(rows) { row in
                    rowView(for: row)
                }
            }
            .padding(.horizontal, horizontalPadding)
            .padding(.top, rowSpacing)
            .padding(.bottom, rowSpacing)

            // Bottom separator
            if showSeparator {
                Divider()
                    .background(Color.greyA500)
            }
        }
        .background(Color.white)
    }

    // MARK: - Row View

    @ViewBuilder
    private func rowView(for row: InformationRow) -> some View {
        switch row {
        case .referee(let name, let flagName):
            singleRefereeRow(name: name, flagName: flagName)

        case .referees(let referees):
            multipleRefereesRow(referees: referees)

        case .venue(let name, let city):
            venueRow(name: name, city: city)

        case .capacity(let value):
            simpleRow(icon: row.icon, label: row.label, value: value)

        case .attendance(let value):
            simpleRow(icon: row.icon, label: row.label, value: value)
        }
    }

    // MARK: - Single Referee Row

    private func singleRefereeRow(name: String, flagName: String?) -> some View {
        HStack(alignment: .top, spacing: contentGap) {
            // Left content: Icon + Label
            HStack(spacing: leftContentGap) {
                FSIconContainer(
                    customIcon: "incidents-whistle",
                    size: .s16,
                    color: .greyC500
                )

                Text("Referee")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .lineLimit(1)
            }

            Spacer(minLength: 0)

            // Right content: Name + Flag
            HStack(spacing: valueGap) {
                Text(name)
                    .font(.captionMRegular)
                    .foregroundColor(.brandSlateBlack500)
                    .multilineTextAlignment(.trailing)

                if let flag = flagName {
                    Image(flag)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: flagWidth, height: flagHeight)
                }
            }
        }
    }

    // MARK: - Multiple Referees Row

    private func multipleRefereesRow(referees: [(name: String, flagName: String?)]) -> some View {
        VStack(alignment: .trailing, spacing: valueGap) {
            // First row with icon and label
            HStack(alignment: .top, spacing: contentGap) {
                // Left content: Icon + Label
                HStack(spacing: leftContentGap) {
                    FSIconContainer(
                        customIcon: "icon-whistle",
                        size: .s16,
                        color: .greyC500
                    )

                    Text("Referee")
                        .font(.bodyMRegular)
                        .foregroundColor(.greyC500)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)

                // First referee
                if let firstReferee = referees.first {
                    HStack(spacing: valueGap) {
                        Text(firstReferee.name)
                            .font(.captionMRegular)
                            .foregroundColor(.brandSlateBlack500)
                            .multilineTextAlignment(.trailing)

                        if let flag = firstReferee.flagName {
                            Image(flag)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: flagWidth, height: flagHeight)
                        }
                    }
                }
            }

            // Additional referees (without icon and label)
            ForEach(Array(referees.dropFirst().enumerated()), id: \.offset) { _, referee in
                HStack(spacing: valueGap) {
                    Text(referee.name)
                        .font(.captionMRegular)
                        .foregroundColor(.brandSlateBlack500)
                        .multilineTextAlignment(.trailing)

                    if let flag = referee.flagName {
                        Image(flag)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: flagWidth, height: flagHeight)
                    }
                }
            }
        }
    }

    // MARK: - Venue Row

    private func venueRow(name: String, city: String?) -> some View {
        HStack(alignment: .top, spacing: contentGap) {
            // Left content: Icon + Label
            HStack(spacing: leftContentGap) {
                FSIconContainer(
                    customIcon: "other-venue", // TODO: Replace with stadium icon
                    size: .s16,
                    color: .greyC500
                )

                Text("Venue")
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .lineLimit(1)
            }

            Spacer(minLength: 0)

            // Right content: Venue name + optional city
            VStack(alignment: .trailing, spacing: 0) {
                Text(name)
                    .font(.captionMRegular)
                    .foregroundColor(.brandSlateBlack500)
                    .multilineTextAlignment(.trailing)

                if let city = city {
                    Text("(\(city))")
                        .font(.captionMRegular)
                        .foregroundColor(.brandSlateBlack500)
                        .multilineTextAlignment(.trailing)
                }
            }
        }
    }

    // MARK: - Simple Row (Capacity, Attendance)

    private func simpleRow(icon: String, label: String, value: String) -> some View {
        HStack(alignment: .top, spacing: contentGap) {
            // Left content: Icon + Label
            HStack(spacing: leftContentGap) {
                FSIconContainer(
                    customIcon: icon,
                    size: .s16,
                    color: .greyC500
                )

                Text(label)
                    .font(.bodyMRegular)
                    .foregroundColor(.greyC500)
                    .lineLimit(1)
            }

            Spacer(minLength: 0)

            // Right content: Value
            Text(value)
                .font(.captionMRegular)
                .foregroundColor(.brandSlateBlack500)
                .multilineTextAlignment(.trailing)
        }
    }
}

// MARK: - Preview

#Preview("Match Information Widget - All Fields") {
    ScrollView {
        VStack(spacing: 0) {
            FSMatchInformationRowWidget(
                rows: [
                    .referee(name: "Sundberg J.", flagName: "Canada"),
                    .venue(name: "Trening Centar Petar Miloševski", city: "Skopje"),
                    .capacity(value: "Value name"),
                    .attendance(value: "2 304")
                ]
            )

            Color.greyA200.frame(height: 16)

            FSMatchInformationRowWidget(
                rows: [
                    .venue(name: "Bank Respublika Arena", city: "Masazir"),
                    .capacity(value: "Value name")
                ]
            )
        }
    }
    .background(Color(hex: "F5F5F5"))
}

#Preview("Match Information Widget - Multiple Referees") {
    ScrollView {
        VStack(spacing: 0) {
            FSMatchInformationRowWidget(
                rows: [
                    .referees(referees: [
                        (name: "Sabotic J.", flagName: "Germany"),
                        (name: "Flores A.", flagName: "Brazil")
                    ]),
                    .venue(name: "Estadio Hernando Siles", city: "La Paz"),
                    .capacity(value: "Value name")
                ]
            )

            Color.greyA200.frame(height: 16)

            FSMatchInformationRowWidget(
                rows: [
                    .referee(name: "Sabotic J.", flagName: "Germany"),
                    .venue(name: "Boris Paichadze Dinamo Arena", city: "Tbilisi"),
                    .capacity(value: "Value name"),
                    .attendance(value: "2 304")
                ]
            )
        }
    }
    .background(Color(hex: "F5F5F5"))
}

#Preview("Match Information Widget - Minimal") {
    ScrollView {
        VStack(spacing: 0) {
            FSMatchInformationRowWidget(
                rows: [
                    .venue(name: "Wembley Stadium", city: "London")
                ]
            )

            Color.greyA200.frame(height: 16)

            FSMatchInformationRowWidget(
                rows: [
                    .capacity(value: "90 000")
                ],
                showSeparator: false
            )
        }
    }
    .background(Color(hex: "F5F5F5"))
}

#Preview("Match Information Widget - Venue Variations") {
    ScrollView {
        VStack(spacing: 0) {
            Text("Venue with city")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding()

            FSMatchInformationRowWidget(
                rows: [
                    .venue(name: "Old Trafford", city: "Manchester")
                ]
            )

            Color.greyA200.frame(height: 16)

            Text("Venue without city")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding()

            FSMatchInformationRowWidget(
                rows: [
                    .venue(name: "Santiago Bernabéu", city: nil)
                ]
            )
        }
    }
    .background(Color(hex: "F5F5F5"))
}

#Preview("Match Information Widget - Real Data") {
    ScrollView {
        VStack(spacing: 16) {
            Text("Premier League Match")
                .font(.headline)
                .padding()

            FSMatchInformationRowWidget(
                rows: [
                    .referee(name: "Oliver M.", flagName: "England"),
                    .venue(name: "Anfield", city: "Liverpool"),
                    .capacity(value: "54 074"),
                    .attendance(value: "53 412")
                ]
            )

            Text("Champions League Match")
                .font(.headline)
                .padding()

            FSMatchInformationRowWidget(
                rows: [
                    .referees(referees: [
                        (name: "Taylor A.", flagName: "England"),
                        (name: "Makkelie D.", flagName: "Netherlands")
                    ]),
                    .venue(name: "Allianz Arena", city: "Munich"),
                    .capacity(value: "75 000"),
                    .attendance(value: "74 879")
                ]
            )

            Text("Minimal Information")
                .font(.headline)
                .padding()

            FSMatchInformationRowWidget(
                rows: [
                    .venue(name: "Camp Nou", city: "Barcelona"),
                    .capacity(value: "99 354")
                ],
                showSeparator: false
            )
        }
    }
    .background(Color(hex: "F5F5F5"))
}
