//
//  FSSectionHeaderTrailing.swift
//  FlashscorePrototype
//
//  Component: Trailing content for section headers (icon, label, or disclosure)
//  Category: Primitive
//  Figma Node IDs:
//    - Base Component: 46395:136458 🔑 (AtomsHeadersSectionRightContent)
//    - Type=Icon: 46395:136459
//    - Type=Disclosure: 46395:136458 (Advertisement text)
//    - Type=Label: (Label variant)
//  Figma Component: "Atoms/Headers/Section/Right Content"
//  SwiftUI Name: FSSectionHeaderTrailing ✅ (Correct naming)
//
//  Props:
//  - type: TrailingType - One of: icon, label(String), disclosure
//
//  Variants:
//  - Icon: Info icon button (16x16 px)
//  - Label: Custom uppercase label text (12pt bold, #555E61)
//  - Disclosure: "Advertisement" text (8pt regular, #999)
//

import SwiftUI

/// FlashScore section header trailing content component
struct FSSectionHeaderTrailing: View {

    // MARK: - Properties

    let type: TrailingType

    // MARK: - Trailing Type

    enum TrailingType {
        case icon                       // Info icon
        case label(String)              // Uppercase label text
        case disclosure                 // "Advertisement" disclosure

        var textColor: Color {
            switch self {
            case .icon, .disclosure:
                return .greyB500  // #999999
            case .label:
                return .greyC500  // #555E61
            }
        }
    }

    // MARK: - Initialization

    init(type: TrailingType) {
        self.type = type
    }

    // MARK: - Body

    var body: some View {
        HStack(spacing: 0) {
            switch type {
            case .icon:
                Image(systemName: "info.circle")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(type.textColor)

            case .label(let text):
                Text(text.uppercased())
                    .font(.labelLBold)  // 12pt bold
                    .foregroundColor(type.textColor)
                    .padding(.trailing, 6)

            case .disclosure:
                Text("Advertisement")
                    .font(.labelXSRegular)  // 8pt regular
                    .foregroundColor(type.textColor)
                    .padding(.trailing, 6)
            }
        }
    }
}

// MARK: - Preview

#Preview("Section Header Trailing - All Types") {
    VStack(alignment: .leading, spacing: 24) {
        VStack(alignment: .leading, spacing: 8) {
            Text("Icon Type")
                .font(.caption)
                .foregroundColor(.secondary)

            FSSectionHeaderTrailing(type: .icon)
        }

        Divider()

        VStack(alignment: .leading, spacing: 8) {
            Text("Label Type")
                .font(.caption)
                .foregroundColor(.secondary)

            FSSectionHeaderTrailing(type: .label("LIVE"))
        }

        VStack(alignment: .leading, spacing: 8) {
            FSSectionHeaderTrailing(type: .label("ALL"))
        }

        VStack(alignment: .leading, spacing: 8) {
            FSSectionHeaderTrailing(type: .label("PREMIUM"))
        }

        Divider()

        VStack(alignment: .leading, spacing: 8) {
            Text("Disclosure Type")
                .font(.caption)
                .foregroundColor(.secondary)

            FSSectionHeaderTrailing(type: .disclosure)
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Section Header Trailing - In Context") {
    VStack(alignment: .leading, spacing: 16) {
        // Icon trailing
        HStack {
            Text("Top Stories")
                .font(.headline)

            Spacer()

            FSSectionHeaderTrailing(type: .icon)
        }
        .padding(.horizontal)

        Divider()

        // Label trailing
        HStack {
            Text("Matches")
                .font(.headline)

            Spacer()

            FSSectionHeaderTrailing(type: .label("LIVE"))
        }
        .padding(.horizontal)

        Divider()

        // Label trailing with live badge
        HStack {
            HStack(spacing: 8) {
                Text("Football")
                    .font(.headline)

                FSLiveBadge()
            }

            Spacer()

            FSSectionHeaderTrailing(type: .label("VIEW ALL"))
        }
        .padding(.horizontal)

        Divider()

        // Disclosure trailing
        HStack {
            Text("Sponsored Content")
                .font(.subheadline)
                .foregroundColor(.secondary)

            Spacer()

            FSSectionHeaderTrailing(type: .disclosure)
        }
        .padding(.horizontal)
    }
    .padding(.vertical)
    .background(Color(.systemGroupedBackground))
}

#Preview("Section Header Trailing - Full Headers") {
    VStack(alignment: .leading, spacing: 0) {
        // Header with icon
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("PREMIER LEAGUE")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .textCase(.uppercase)

                Spacer()

                FSSectionHeaderTrailing(type: .icon)
            }

            // Content
            VStack(spacing: 8) {
                HStack {
                    Text("Manchester United vs Liverpool")
                    Spacer()
                    Text("18:00")
                        .foregroundColor(.secondary)
                }
                .font(.subheadline)

                HStack {
                    Text("Arsenal vs Chelsea")
                    Spacer()
                    Text("20:30")
                        .foregroundColor(.secondary)
                }
                .font(.subheadline)
            }
        }
        .padding()
        .background(Color(.systemBackground))

        Divider()

        // Header with label
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 8) {
                    Text("LIVE MATCHES")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .textCase(.uppercase)

                    FSLiveBadge()
                }

                Spacer()

                FSSectionHeaderTrailing(type: .label("VIEW ALL"))
            }

            // Content
            VStack(spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Barcelona vs Real Madrid")
                            .font(.subheadline)
                        Text("La Liga")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    Text("1 - 0")
                        .font(.headline)
                        .foregroundColor(.brandRed500)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))

        Divider()

        // Header with disclosure
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("FEATURED OFFERS")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .textCase(.uppercase)

                Spacer()

                FSSectionHeaderTrailing(type: .disclosure)
            }

            // Content
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Get 100% Bonus")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    Text("Sign up now and claim your bonus")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                FSBookmakerButton(
                    text: "Sign Up",
                    bookmaker: .bet365
                )
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)
        }
        .padding()
        .background(Color(.systemBackground))
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Section Header Trailing - Variations") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            // Different label variations
            Group {
                Text("Label Variations")
                    .font(.headline)
                    .padding(.horizontal)

                VStack(spacing: 12) {
                    HStack {
                        Text("Top Players")
                            .font(.subheadline)
                        Spacer()
                        FSSectionHeaderTrailing(type: .label("SEE MORE"))
                    }

                    HStack {
                        Text("Highlights")
                            .font(.subheadline)
                        Spacer()
                        FSSectionHeaderTrailing(type: .label("ALL"))
                    }

                    HStack {
                        Text("Premium Features")
                            .font(.subheadline)
                        Spacer()
                        FSSectionHeaderTrailing(type: .label("UPGRADE"))
                    }

                    HStack {
                        Text("Statistics")
                            .font(.subheadline)
                        Spacer()
                        FSSectionHeaderTrailing(type: .label("FULL STATS"))
                    }
                }
                .padding(.horizontal)
            }

            Divider()
                .padding(.vertical, 8)

            // Icon usage
            Group {
                Text("Icon Usage")
                    .font(.headline)
                    .padding(.horizontal)

                VStack(spacing: 12) {
                    HStack {
                        Text("How it works")
                            .font(.subheadline)
                        Spacer()
                        FSSectionHeaderTrailing(type: .icon)
                    }

                    HStack {
                        Text("About rankings")
                            .font(.subheadline)
                        Spacer()
                        FSSectionHeaderTrailing(type: .icon)
                    }

                    HStack {
                        Text("Rules & regulations")
                            .font(.subheadline)
                        Spacer()
                        FSSectionHeaderTrailing(type: .icon)
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical)
    }
    .background(Color(.systemGroupedBackground))
}
