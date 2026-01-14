//
//  FSFormBadge.swift
//  FlashscorePrototype
//
//  Component: Form badge for displaying win/draw/lose results
//  Category: Primitive
//  Figma Node ID: 13:4367 🔑 PRIMARY KEY
//  Figma Component: "Badges/Form"
//  SwiftUI Name: FSFormBadge ✅ (Correct naming)
//

import SwiftUI

/// FlashScore form badge component for displaying match form/results
struct FSFormBadge: View {

    // MARK: - Properties

    let type: FormType

    // MARK: - Form Type

    enum FormType {
        case win            // W - Green
        case draw           // D - Yellow/Orange
        case lose           // L - Red
        case next           // ? - Gray (upcoming match)
        case winDraw        // W with Draw corner indicator
        case loseDraw       // L with Draw corner indicator

        var backgroundColor: Color {
            switch self {
            case .win, .winDraw:
                return .statusWin
            case .draw:
                return .statusDraw
            case .lose, .loseDraw:
                return .statusLose
            case .next:
                return .greyA500
            }
        }

        var text: String {
            switch self {
            case .win, .winDraw:
                return "W"
            case .draw:
                return "D"
            case .lose, .loseDraw:
                return "L"
            case .next:
                return "?"
            }
        }

        var textColor: Color {
            return .white
        }

        var hasCornerIndicator: Bool {
            switch self {
            case .winDraw, .loseDraw:
                return true
            default:
                return false
            }
        }
    }

    // MARK: - Initialization

    init(type: FormType) {
        self.type = type
    }

    // MARK: - Body

    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Main badge
            Text(type.text)
                .font(.labelLBold)  // 12pt bold
                .foregroundColor(type.textColor)
                .frame(width: 20, height: 20)
                .background(type.backgroundColor)
                .cornerRadius(4)

            // Corner indicator for dual states
            if type.hasCornerIndicator {
                Triangle()
                    .fill(Color.statusDraw)
                    .frame(width: 10, height: 10)
                    .offset(x: 0, y: 0)
            }
        }
        .frame(width: 20, height: 20)
    }
}

// MARK: - Triangle Shape for Corner Indicator

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Preview

#Preview("Form Badge - All Types") {
    VStack(alignment: .leading, spacing: 24) {
        VStack(alignment: .leading, spacing: 12) {
            Text("Basic Form Types")
                .font(.headline)

            HStack(spacing: 12) {
                VStack(spacing: 4) {
                    FSFormBadge(type: .win)
                    Text("Win")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                VStack(spacing: 4) {
                    FSFormBadge(type: .draw)
                    Text("Draw")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                VStack(spacing: 4) {
                    FSFormBadge(type: .lose)
                    Text("Lose")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                VStack(spacing: 4) {
                    FSFormBadge(type: .next)
                    Text("Next")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
        }

        Divider()

        VStack(alignment: .leading, spacing: 12) {
            Text("Dual State Types")
                .font(.headline)

            HStack(spacing: 12) {
                VStack(spacing: 4) {
                    FSFormBadge(type: .winDraw)
                    Text("Win-Draw")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                VStack(spacing: 4) {
                    FSFormBadge(type: .loseDraw)
                    Text("Lose-Draw")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
        }

        Divider()

        VStack(alignment: .leading, spacing: 12) {
            Text("Form Sequence Example")
                .font(.headline)

            HStack(spacing: 4) {
                FSFormBadge(type: .win)
                FSFormBadge(type: .win)
                FSFormBadge(type: .draw)
                FSFormBadge(type: .lose)
                FSFormBadge(type: .winDraw)
                FSFormBadge(type: .next)
            }
        }
    }
    .padding()
    .background(Color(.systemBackground))
}

#Preview("Form Badge - Team Form") {
    VStack(alignment: .leading, spacing: 16) {
        // Example team form display
        VStack(alignment: .leading, spacing: 8) {
            Text("Manchester United")
                .font(.headline)

            HStack(spacing: 4) {
                FSFormBadge(type: .win)
                FSFormBadge(type: .win)
                FSFormBadge(type: .lose)
                FSFormBadge(type: .draw)
                FSFormBadge(type: .win)
            }
        }

        VStack(alignment: .leading, spacing: 8) {
            Text("Liverpool")
                .font(.headline)

            HStack(spacing: 4) {
                FSFormBadge(type: .win)
                FSFormBadge(type: .winDraw)
                FSFormBadge(type: .draw)
                FSFormBadge(type: .win)
                FSFormBadge(type: .win)
            }
        }

        VStack(alignment: .leading, spacing: 8) {
            Text("Arsenal")
                .font(.headline)

            HStack(spacing: 4) {
                FSFormBadge(type: .lose)
                FSFormBadge(type: .loseDraw)
                FSFormBadge(type: .draw)
                FSFormBadge(type: .win)
                FSFormBadge(type: .next)
            }
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
