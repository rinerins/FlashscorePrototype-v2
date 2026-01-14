//
//  FSRatingBadge.swift
//  FlashscorePrototype
//
//  Component: Rating badge for displaying ratings with color-coded grades
//  Category: Primitive
//  Figma Node ID: 12476:127246 🔑 PRIMARY KEY
//  Figma Component: "Badges/Rating"
//  SwiftUI Name: FSRatingBadge ✅ (Correct naming)
//

import SwiftUI

/// FlashScore rating badge component for displaying ratings
struct FSRatingBadge: View {

    // MARK: - Properties

    let text: String
    let size: BadgeSize
    let type: RatingType
    let value: ValueType
    let showStar: Bool

    // MARK: - Badge Size

    enum BadgeSize {
        case large      // 16pt height
        case medium     // 14pt height

        var height: CGFloat {
            switch self {
            case .large: return 16
            case .medium: return 14
            }
        }

        var font: Font {
            switch self {
            case .large: return .labelLBold      // 12pt bold
            case .medium: return .labelMBold     // 10pt bold
            }
        }

        var lineHeight: CGFloat {
            switch self {
            case .large: return 12
            case .medium: return 10
            }
        }

        var iconSize: CGFloat {
            switch self {
            case .large: return 12
            case .medium: return 10
            }
        }

        var verticalPadding: CGFloat {
            switch self {
            case .large: return 0
            case .medium: return 0.5
            }
        }
    }

    // MARK: - Rating Type

    enum RatingType {
        case best       // Blue - highest rating
        case a          // Dark Green
        case b          // Light Green
        case c          // Yellow/Orange
        case d          // Orange
        case e          // Red
        case nan        // Gray - no rating available

        var backgroundColor: Color {
            switch self {
            case .best: return .ratingBest
            case .a: return .ratingA
            case .b: return .ratingB
            case .c: return .ratingC
            case .d: return .ratingD
            case .e: return .ratingE
            case .nan: return .ratingNaN
            }
        }

        var textColor: Color {
            return .white
        }
    }

    // MARK: - Value Type

    enum ValueType {
        case exact      // Shows only the rating number
        case average    // Shows average symbol (⌀) before the number
    }

    // MARK: - Initialization

    init(
        text: String = "0.0",
        size: BadgeSize = .large,
        type: RatingType = .best,
        value: ValueType = .exact,
        showStar: Bool = false
    ) {
        self.text = text
        self.size = size
        self.type = type
        self.value = value
        self.showStar = showStar
    }

    // MARK: - Body

    var body: some View {
        HStack(spacing: 2) {
            if value == .average {
                Image(systemName: "circle.slash")
                    .font(.system(size: size.iconSize - 2, weight: .bold))
                    .foregroundColor(type.textColor)
            }

            Text(type == .nan ? "–" : text)
                .font(size.font)
                .foregroundColor(type.textColor)
                .lineLimit(1)
        }
        .padding(.horizontal, 2)
        .padding(.top, size.verticalPadding)
        .padding(.bottom, size == .large ? 0.2 : 0)
        .frame(height: size.height)
        .background(type.backgroundColor)
        .cornerRadius(4)
        .overlay(
            Group {
                if showStar && type == .best {
                    Image(systemName: "star.fill")
                        .font(.system(size: size.iconSize - 2, weight: .bold))
                        .foregroundColor(type.backgroundColor)
                        .offset(x: size == .large ? 14 : 7, y: size == .large ? -14 : -8.75)
                }
            }
        )
    }
}

// MARK: - Preview

#Preview("Rating Badge - Large Size") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Large - Exact")
            .font(.caption)
            .foregroundColor(.secondary)

        HStack(spacing: 12) {
            FSRatingBadge(text: "0.0", size: .large, type: .best, value: .exact, showStar: true)
            FSRatingBadge(text: "0.0", size: .large, type: .a, value: .exact)
            FSRatingBadge(text: "0.0", size: .large, type: .b, value: .exact)
            FSRatingBadge(text: "0.0", size: .large, type: .c, value: .exact)
            FSRatingBadge(text: "0.0", size: .large, type: .d, value: .exact)
            FSRatingBadge(text: "0.0", size: .large, type: .e, value: .exact)
            FSRatingBadge(text: "–", size: .large, type: .nan, value: .exact)
        }

        Divider()

        Text("Large - Average")
            .font(.caption)
            .foregroundColor(.secondary)

        HStack(spacing: 12) {
            FSRatingBadge(text: "0.0", size: .large, type: .a, value: .average)
            FSRatingBadge(text: "0.0", size: .large, type: .b, value: .average)
            FSRatingBadge(text: "0.0", size: .large, type: .c, value: .average)
            FSRatingBadge(text: "0.0", size: .large, type: .d, value: .average)
            FSRatingBadge(text: "0.0", size: .large, type: .e, value: .average)
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Rating Badge - Medium Size") {
    VStack(alignment: .leading, spacing: 16) {
        Text("Medium - Exact")
            .font(.caption)
            .foregroundColor(.secondary)

        HStack(spacing: 12) {
            FSRatingBadge(text: "0.0", size: .medium, type: .best, value: .exact, showStar: true)
            FSRatingBadge(text: "0.0", size: .medium, type: .a, value: .exact)
            FSRatingBadge(text: "0.0", size: .medium, type: .b, value: .exact)
            FSRatingBadge(text: "0.0", size: .medium, type: .c, value: .exact)
            FSRatingBadge(text: "0.0", size: .medium, type: .d, value: .exact)
            FSRatingBadge(text: "0.0", size: .medium, type: .e, value: .exact)
            FSRatingBadge(text: "–", size: .medium, type: .nan, value: .exact)
        }

        Divider()

        Text("Medium - Average")
            .font(.caption)
            .foregroundColor(.secondary)

        HStack(spacing: 12) {
            FSRatingBadge(text: "0.0", size: .medium, type: .a, value: .average)
            FSRatingBadge(text: "0.0", size: .medium, type: .b, value: .average)
            FSRatingBadge(text: "0.0", size: .medium, type: .c, value: .average)
            FSRatingBadge(text: "0.0", size: .medium, type: .d, value: .average)
            FSRatingBadge(text: "0.0", size: .medium, type: .e, value: .average)
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Rating Badge - All Variants") {
    ScrollView {
        VStack(alignment: .leading, spacing: 24) {
            Group {
                Text("LARGE SIZE")
                    .font(.headline)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Exact Values")
                        .font(.caption)
                    HStack(spacing: 8) {
                        FSRatingBadge(text: "9.5", size: .large, type: .best, value: .exact, showStar: true)
                        FSRatingBadge(text: "8.7", size: .large, type: .a, value: .exact)
                        FSRatingBadge(text: "7.2", size: .large, type: .b, value: .exact)
                        FSRatingBadge(text: "6.1", size: .large, type: .c, value: .exact)
                        FSRatingBadge(text: "5.3", size: .large, type: .d, value: .exact)
                        FSRatingBadge(text: "4.8", size: .large, type: .e, value: .exact)
                        FSRatingBadge(size: .large, type: .nan, value: .exact)
                    }

                    Text("Average Values")
                        .font(.caption)
                    HStack(spacing: 8) {
                        FSRatingBadge(text: "8.7", size: .large, type: .a, value: .average)
                        FSRatingBadge(text: "7.2", size: .large, type: .b, value: .average)
                        FSRatingBadge(text: "6.1", size: .large, type: .c, value: .average)
                        FSRatingBadge(text: "5.3", size: .large, type: .d, value: .average)
                        FSRatingBadge(text: "4.8", size: .large, type: .e, value: .average)
                    }
                }
            }

            Divider()

            Group {
                Text("MEDIUM SIZE")
                    .font(.headline)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Exact Values")
                        .font(.caption)
                    HStack(spacing: 8) {
                        FSRatingBadge(text: "9.5", size: .medium, type: .best, value: .exact, showStar: true)
                        FSRatingBadge(text: "8.7", size: .medium, type: .a, value: .exact)
                        FSRatingBadge(text: "7.2", size: .medium, type: .b, value: .exact)
                        FSRatingBadge(text: "6.1", size: .medium, type: .c, value: .exact)
                        FSRatingBadge(text: "5.3", size: .medium, type: .d, value: .exact)
                        FSRatingBadge(text: "4.8", size: .medium, type: .e, value: .exact)
                        FSRatingBadge(size: .medium, type: .nan, value: .exact)
                    }

                    Text("Average Values")
                        .font(.caption)
                    HStack(spacing: 8) {
                        FSRatingBadge(text: "8.7", size: .medium, type: .a, value: .average)
                        FSRatingBadge(text: "7.2", size: .medium, type: .b, value: .average)
                        FSRatingBadge(text: "6.1", size: .medium, type: .c, value: .average)
                        FSRatingBadge(text: "5.3", size: .medium, type: .d, value: .average)
                        FSRatingBadge(text: "4.8", size: .medium, type: .e, value: .average)
                    }
                }
            }
        }
        .padding()
    }
}
