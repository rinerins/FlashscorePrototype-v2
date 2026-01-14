//
//  FSButton.swift
//  FlashscorePrototype
//
//  Component: Fundamental button with multiple intents and sizes
//  Category: Primitive
//  Figma Node IDs:
//    - Primary/Large: 3512:85364 🔑
//    - Primary/Medium: 28423:62479 🔑
//    - Primary/Small: 28423:62895 🔑
//    - BrandRed/Large: 28438:294491 🔑
//    - BrandRed/Medium: 28438:293564 🔑
//    - BrandRed/Small: 3516:86979 🔑
//    - Secondary/Large: 28438:295352 🔑
//    - Secondary/Medium: 28442:296561 🔑
//    - Secondary/Small: 28442:297307 🔑
//  Figma Component: "Buttons/[Intent]/[Size]"
//  SwiftUI Name: FSButton ✅ (Unified component with variants)
//
//  Props:
//  - text: String - Button text (optional for icon-only)
//  - intent: ButtonIntent - Visual style (primary, brandRed, secondary)
//  - size: ButtonSize - Button height (large 48px, medium 40px, small 32px)
//  - leadingIcon: String? - Optional icon before text
//  - trailingIcon: String? - Optional icon after text
//  - fullWidth: Bool - Expand to fill available width
//  - action: () -> Void - Button tap action
//
//  Variants:
//  - 3 Intents: Primary (dark blue), BrandRed (red), Secondary (bordered)
//  - 3 Sizes: Large (48px), Medium (40px), Small (32px)
//  - 5 Icon Types: Only text, Leading icon, Trailing icon, Both icons, Only icon
//

import SwiftUI

/// FlashScore fundamental button component
/// Supports multiple intents, sizes, and icon configurations
struct FSButton: View {

    // MARK: - Button Intent

    enum ButtonIntent {
        case primary        // Dark blue background, white text
        case brandRed       // Red background, white text
        case secondary      // White background with border, gray text

        var backgroundColor: Color {
            switch self {
            case .primary:
                return .brandSlateBlack500  // #0f2d37
            case .brandRed:
                return .brandRed500         // #ff0046
            case .secondary:
                return .clear
            }
        }

        var foregroundColor: Color {
            switch self {
            case .primary, .brandRed:
                return .white
            case .secondary:
                return .greyC500            // #555e61
            }
        }

        var borderColor: Color? {
            switch self {
            case .primary, .brandRed:
                return nil
            case .secondary:
                return .greyA500            // #eee
            }
        }
    }

    // MARK: - Button Size

    enum ButtonSize {
        case large          // 48px height
        case medium         // 40px height
        case small          // 32px height

        var height: CGFloat {
            switch self {
            case .large: return 48
            case .medium: return 40
            case .small: return 32
            }
        }

        var minWidth: CGFloat {
            return height  // Square for icon-only buttons
        }
    }

    // MARK: - Properties

    let text: String?
    let intent: ButtonIntent
    let size: ButtonSize
    let leadingIcon: String?
    let trailingIcon: String?
    let fullWidth: Bool
    let action: () -> Void

    // MARK: - Constants

    private let cornerRadius: CGFloat = 8
    private let horizontalPadding: CGFloat = 12
    private let iconSize: CGFloat = 16
    private let contentGap: CGFloat = 8

    // MARK: - Computed Properties

    private var isIconOnly: Bool {
        text == nil && (leadingIcon != nil || trailingIcon != nil)
    }

    // MARK: - Initialization

    init(
        text: String? = nil,
        intent: ButtonIntent = .primary,
        size: ButtonSize = .large,
        leadingIcon: String? = nil,
        trailingIcon: String? = nil,
        fullWidth: Bool = false,
        action: @escaping () -> Void = {}
    ) {
        self.text = text
        self.intent = intent
        self.size = size
        self.leadingIcon = leadingIcon
        self.trailingIcon = trailingIcon
        self.fullWidth = fullWidth
        self.action = action
    }

    // MARK: - Convenience Initializers

    /// Create button with text only
    init(
        _ text: String,
        intent: ButtonIntent = .primary,
        size: ButtonSize = .large,
        fullWidth: Bool = false,
        action: @escaping () -> Void = {}
    ) {
        self.init(
            text: text,
            intent: intent,
            size: size,
            leadingIcon: nil,
            trailingIcon: nil,
            fullWidth: fullWidth,
            action: action
        )
    }

    /// Create icon-only button
    init(
        icon: String,
        intent: ButtonIntent = .primary,
        size: ButtonSize = .large,
        action: @escaping () -> Void = {}
    ) {
        self.init(
            text: nil,
            intent: intent,
            size: size,
            leadingIcon: icon,
            trailingIcon: nil,
            fullWidth: false,
            action: action
        )
    }

    // MARK: - Body

    var body: some View {
        Button(action: action) {
            HStack(spacing: contentGap) {
                // Leading icon
                if let icon = leadingIcon {
                    FSIconContainer(
                        customIcon: icon,
                        size: .s16,
                        color: intent.foregroundColor
                    )
                }

                // Text
                if let text = text {
                    Text(text.uppercased())
                        .font(.overline2Bold)  // 12pt bold, uppercase
                        .foregroundColor(intent.foregroundColor)
                        .lineLimit(1)
                        .frame(maxWidth: fullWidth ? .infinity : nil)
                }

                // Trailing icon
                if let icon = trailingIcon {
                    FSIconContainer(
                        customIcon: icon,
                        size: .s16,
                        color: intent.foregroundColor
                    )
                }
            }
            .padding(.horizontal, isIconOnly ? 0 : horizontalPadding)
            .frame(height: size.height)
            .frame(minWidth: size.minWidth)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .background(intent.backgroundColor)
            .cornerRadius(cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(intent.borderColor ?? Color.clear, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview

#Preview("FSButton - All Intents") {
    ScrollView {
        VStack(alignment: .leading, spacing: 32) {
            // Primary Intent
            VStack(alignment: .leading, spacing: 16) {
                Text("Primary Intent")
                    .font(.headline)

                VStack(spacing: 12) {
                    FSButton("Login", intent: .primary, size: .large)
                    FSButton("Sign Up", intent: .primary, size: .medium)
                    FSButton("Submit", intent: .primary, size: .small)
                }
            }

            Divider()

            // BrandRed Intent
            VStack(alignment: .leading, spacing: 16) {
                Text("BrandRed Intent")
                    .font(.headline)

                VStack(spacing: 12) {
                    FSButton("Live Betting", intent: .brandRed, size: .large)
                    FSButton("Watch Live", intent: .brandRed, size: .medium)
                    FSButton("Bet Now", intent: .brandRed, size: .small)
                }
            }

            Divider()

            // Secondary Intent
            VStack(alignment: .leading, spacing: 16) {
                Text("Secondary Intent")
                    .font(.headline)

                VStack(spacing: 12) {
                    FSButton("Cancel", intent: .secondary, size: .large)
                    FSButton("More Options", intent: .secondary, size: .medium)
                    FSButton("Close", intent: .secondary, size: .small)
                }
            }
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("FSButton - With Icons") {
    ScrollView {
        VStack(alignment: .leading, spacing: 32) {
            // Leading Icon
            VStack(alignment: .leading, spacing: 16) {
                Text("Leading Icon")
                    .font(.headline)

                VStack(spacing: 12) {
                    FSButton(
                        text: "Add Favorite",
                        intent: .primary,
                        size: .large,
                        leadingIcon: "icon-favorite"
                    )
                    FSButton(
                        text: "Search",
                        intent: .brandRed,
                        size: .medium,
                        leadingIcon: "search"
                    )
                    FSButton(
                        text: "Filter",
                        intent: .secondary,
                        size: .small,
                        leadingIcon: "calendar"
                    )
                }
            }

            Divider()

            // Trailing Icon
            VStack(alignment: .leading, spacing: 16) {
                Text("Trailing Icon")
                    .font(.headline)

                VStack(spacing: 12) {
                    FSButton(
                        text: "Next Step",
                        intent: .primary,
                        size: .large,
                        trailingIcon: "chevron-right"
                    )
                    FSButton(
                        text: "Continue",
                        intent: .brandRed,
                        size: .medium,
                        trailingIcon: "chevron-right"
                    )
                    FSButton(
                        text: "Go",
                        intent: .secondary,
                        size: .small,
                        trailingIcon: "chevron-right"
                    )
                }
            }

            Divider()

            // Both Icons
            VStack(alignment: .leading, spacing: 16) {
                Text("Leading + Trailing Icons")
                    .font(.headline)

                VStack(spacing: 12) {
                    FSButton(
                        text: "Date Range",
                        intent: .primary,
                        size: .large,
                        leadingIcon: "calendar",
                        trailingIcon: "chevron-down"
                    )
                    FSButton(
                        text: "Options",
                        intent: .brandRed,
                        size: .medium,
                        leadingIcon: "settings",
                        trailingIcon: "chevron-down"
                    )
                    FSButton(
                        text: "Filter",
                        intent: .secondary,
                        size: .small,
                        leadingIcon: "calendar",
                        trailingIcon: "chevron-down"
                    )
                }
            }

            Divider()

            // Icon Only
            VStack(alignment: .leading, spacing: 16) {
                Text("Icon Only")
                    .font(.headline)

                HStack(spacing: 12) {
                    FSButton(icon: "icon-favorite", intent: .primary, size: .large)
                    FSButton(icon: "search", intent: .brandRed, size: .medium)
                    FSButton(icon: "calendar", intent: .secondary, size: .small)
                }
            }
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("FSButton - Full Width") {
    VStack(spacing: 16) {
        Text("Full Width Buttons")
            .font(.headline)

        FSButton("Login", intent: .primary, size: .large, fullWidth: true)
        FSButton("Create Account", intent: .brandRed, size: .large, fullWidth: true)
        FSButton("Cancel", intent: .secondary, size: .large, fullWidth: true)

        Divider()

        Text("Full Width with Icons")
            .font(.headline)

        FSButton(
            text: "Continue to Checkout",
            intent: .brandRed,
            size: .large,
            trailingIcon: "chevron-right",
            fullWidth: true
        )

        FSButton(
            text: "Add to Favorites",
            intent: .primary,
            size: .medium,
            leadingIcon: "icon-favorite",
            fullWidth: true
        )
    }
    .padding()
    .background(Color.greyA200)
}

#Preview("FSButton - Interactive") {
    struct InteractivePreview: View {
        @State private var selectedIntent = 0
        @State private var selectedSize = 0
        @State private var tapCount = 0

        let intents: [FSButton.ButtonIntent] = [.primary, .brandRed, .secondary]
        let intentNames = ["Primary", "BrandRed", "Secondary"]
        let sizes: [FSButton.ButtonSize] = [.large, .medium, .small]
        let sizeNames = ["Large", "Medium", "Small"]

        var body: some View {
            VStack(spacing: 24) {
                Text("Button Playground")
                    .font(.headline)

                // Intent selector
                HStack(spacing: 12) {
                    ForEach(0..<intents.count, id: \.self) { index in
                        FSButton(
                            intentNames[index],
                            intent: intents[index],
                            size: .small,
                            fullWidth: false
                        ) {
                            selectedIntent = index
                        }
                    }
                }

                // Size selector
                HStack(spacing: 12) {
                    ForEach(0..<sizes.count, id: \.self) { index in
                        FSButton(
                            sizeNames[index],
                            intent: .secondary,
                            size: .small,
                            fullWidth: false
                        ) {
                            selectedSize = index
                        }
                    }
                }

                Divider()

                // Interactive button
                FSButton(
                    "Tap Me!",
                    intent: intents[selectedIntent],
                    size: sizes[selectedSize]
                ) {
                    tapCount += 1
                }

                Text("Tapped \(tapCount) times")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color.greyA200)
        }
    }

    return InteractivePreview()
}

#Preview("FSButton - Real World Examples") {
    ScrollView {
        VStack(spacing: 24) {
            // Login screen
            VStack(alignment: .leading, spacing: 16) {
                Text("Login Screen")
                    .font(.headline)

                VStack(spacing: 12) {
                    FSButton(
                        "Log In",
                        intent: .primary,
                        size: .large,
                        fullWidth: true
                    )

                    FSButton(
                        "Create Account",
                        intent: .secondary,
                        size: .large,
                        fullWidth: true
                    )
                }
            }

            Divider()

            // Match detail actions
            VStack(alignment: .leading, spacing: 16) {
                Text("Match Detail Actions")
                    .font(.headline)

                HStack(spacing: 12) {
                    FSButton(
                        icon: "icon-favorite",
                        intent: .secondary,
                        size: .large
                    )

                    FSButton(
                        text: "Bet Live",
                        intent: .brandRed,
                        size: .large,
                        trailingIcon: "chevron-right",
                        fullWidth: true
                    )
                }
            }

            Divider()

            // Filter bar
            VStack(alignment: .leading, spacing: 16) {
                Text("Filter Bar")
                    .font(.headline)

                HStack(spacing: 8) {
                    FSButton(
                        text: "Date",
                        intent: .secondary,
                        size: .medium,
                        leadingIcon: "calendar",
                        trailingIcon: "chevron-down"
                    )

                    FSButton(
                        text: "League",
                        intent: .secondary,
                        size: .medium,
                        trailingIcon: "chevron-down"
                    )

                    FSButton(
                        icon: "calendar",
                        intent: .secondary,
                        size: .medium
                    )
                }
            }

            Divider()

            // Bottom action bar
            VStack(alignment: .leading, spacing: 16) {
                Text("Bottom Action Bar")
                    .font(.headline)

                HStack(spacing: 12) {
                    FSButton(
                        "Cancel",
                        intent: .secondary,
                        size: .large,
                        fullWidth: true
                    )

                    FSButton(
                        "Confirm",
                        intent: .primary,
                        size: .large,
                        fullWidth: true
                    )
                }
            }
        }
        .padding()
    }
    .background(Color.greyA200)
}
