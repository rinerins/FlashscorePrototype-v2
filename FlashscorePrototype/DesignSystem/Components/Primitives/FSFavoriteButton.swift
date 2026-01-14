//
//  FSFavoriteButton.swift
//  FlashscorePrototype
//
//  Component: Favorite button for toggling favorite state
//  Category: Primitive
//  Figma Node ID: 45:7020 🔑 PRIMARY KEY
//  Figma Component: "Buttons/Favorite"
//  SwiftUI Name: FSFavoriteButton ✅ (Correct naming)
//

import SwiftUI

/// FlashScore favorite button component for adding/removing favorites
struct FSFavoriteButton: View {

    // MARK: - Properties

    @Binding var isActive: Bool
    let action: () -> Void

    // MARK: - Constants

    private let buttonSize: CGFloat = 32
    private let iconSize: CGFloat = 20

    // MARK: - Initialization

    init(isActive: Binding<Bool>, action: @escaping () -> Void = {}) {
        self._isActive = isActive
        self.action = action
    }

    // MARK: - Body

    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
                isActive.toggle()
            }
            action()
        }) {
            ZStack {
                // Button frame
                Rectangle()
                    .fill(Color.clear)
                    .frame(width: buttonSize, height: buttonSize)

                // Star icon
                Image(systemName: isActive ? "star.fill" : "star")
                    .font(.system(size: iconSize, weight: .regular))
                    .foregroundColor(isActive ? .yellow500 : .greyB500)
            }
        }
        .frame(width: buttonSize, height: buttonSize)
        .contentShape(Rectangle())
    }
}

// MARK: - Preview

#Preview("Favorite Button - States") {
    VStack(spacing: 32) {
        VStack(spacing: 8) {
            Text("Inactive State")
                .font(.caption)
                .foregroundColor(.secondary)

            FSFavoriteButton(isActive: .constant(false))
        }

        VStack(spacing: 8) {
            Text("Active State")
                .font(.caption)
                .foregroundColor(.secondary)

            FSFavoriteButton(isActive: .constant(true))
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Favorite Button - Interactive") {
    struct InteractivePreview: View {
        @State private var isFavorite = false

        var body: some View {
            VStack(spacing: 24) {
                Text("Tap to Toggle")
                    .font(.headline)

                FSFavoriteButton(isActive: $isFavorite) {
                    print("Favorite toggled: \(isFavorite)")
                }

                Text(isFavorite ? "★ Favorited" : "☆ Not Favorited")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
        }
    }

    return InteractivePreview()
}

#Preview("Favorite Button - In Context") {
    VStack(alignment: .leading, spacing: 16) {
        // Example: Team card with favorite button
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Manchester United")
                    .font(.headline)
                Text("Premier League")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            FSFavoriteButton(isActive: .constant(true))
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)

        // Example: Match row with favorite button
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Liverpool")
                    Text("2")
                        .fontWeight(.bold)
                }
                HStack {
                    Text("Arsenal")
                    Text("2")
                        .fontWeight(.bold)
                }
            }
            .font(.subheadline)

            Spacer()

            FSFavoriteButton(isActive: .constant(false))
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)

        // Example: News article with favorite button
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Breaking News")
                    .font(.headline)
                Text("Liverpool complete signing of world-class midfielder")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }

            Spacer()

            FSFavoriteButton(isActive: .constant(false))
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
