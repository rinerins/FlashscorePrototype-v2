//
//  FSIconContainer.swift
//  FlashscorePrototype
//
//  Component: Icon container with standardized sizing
//  Category: Primitive
//
//  🚨 CRITICAL DESIGN SYSTEM RULE:
//  ==========================================
//  NEVER USE SF SYMBOLS IN FLASHSCORE!
//  ONLY use asset icons from Assets.xcassets
//  ==========================================
//
//  Full documentation: ComponentCatalog/ICON_USAGE_RULES.md
//
//  ❌ WRONG: Image(systemName: "star.fill")
//  ❌ WRONG: FSIconContainer(sfSymbol: "star.fill", ...)
//  ✅ CORRECT: FSIconContainer(customIcon: "star-filled", size: .s16)
//
//  DESIGN SYSTEM RULES:
//  - All icons in the app MUST use this component to ensure consistent sizing
//  - Icon sizes are strictly defined as multiples of 2: 6px, 8px, 10px, 12px... up to 72px
//  - ONLY use custom icons from Assets catalog (NO SF Symbols)
//
//  Usage:
//  - Replace all Image() calls with FSIconContainer
//  - Use predefined sizes (IconSize enum) for consistency
//  - Use customIcon parameter for all icons (team logos, UI icons, etc.)
//

import SwiftUI

/// FlashScore icon container component
/// Enforces standardized icon sizing across the entire application
struct FSIconContainer: View {

    // MARK: - Icon Type

    enum IconType {
        case sfSymbol(String)       // SF Symbol system icon
        case custom(String)         // Custom icon from Assets
        case flag(String)           // Flag image from Assets/Flags

        var imageName: String {
            switch self {
            case .sfSymbol(let name): return name
            case .custom(let name): return name
            case .flag(let name): return name
            }
        }

        var isSFSymbol: Bool {
            if case .sfSymbol = self { return true }
            return false
        }
    }

    // MARK: - Icon Sizes

    /// Standardized icon sizes - all multiples of 2
    /// Range: 6px to 72px
    enum IconSize {
        case xxxs6      // 6x6
        case xxs8       // 8x8
        case xs10       // 10x10
        case xs12       // 12x12
        case s14        // 14x14
        case s16        // 16x16
        case s18        // 18x18
        case s20        // 20x20
        case m22        // 22x22
        case m24        // 24x24
        case m26        // 26x26
        case m28        // 28x28
        case l30        // 30x30
        case l32        // 32x32
        case l36        // 36x36
        case xl40       // 40x40
        case xl44       // 44x44
        case xl48       // 48x48
        case xxl56      // 56x56
        case xxl64      // 64x64
        case xxxl72     // 72x72

        var dimension: CGFloat {
            switch self {
            case .xxxs6: return 6
            case .xxs8: return 8
            case .xs10: return 10
            case .xs12: return 12
            case .s14: return 14
            case .s16: return 16
            case .s18: return 18
            case .s20: return 20
            case .m22: return 22
            case .m24: return 24
            case .m26: return 26
            case .m28: return 28
            case .l30: return 30
            case .l32: return 32
            case .l36: return 36
            case .xl40: return 40
            case .xl44: return 44
            case .xl48: return 48
            case .xxl56: return 56
            case .xxl64: return 64
            case .xxxl72: return 72
            }
        }
    }

    // MARK: - Shape Style

    enum IconShape {
        case none           // No clipping
        case circle         // Circular clip
        case roundedSquare(CGFloat)  // Rounded rectangle with corner radius

        var clipShape: AnyShape? {
            switch self {
            case .none:
                return nil
            case .circle:
                return AnyShape(Circle())
            case .roundedSquare(let radius):
                return AnyShape(RoundedRectangle(cornerRadius: radius))
            }
        }
    }

    // MARK: - Properties

    let iconType: IconType
    let size: IconSize
    let color: Color?
    let shape: IconShape
    let contentMode: ContentMode

    // MARK: - Initialization

    init(
        iconType: IconType,
        size: IconSize,
        color: Color? = nil,
        shape: IconShape = .none,
        contentMode: ContentMode = .fit
    ) {
        self.iconType = iconType
        self.size = size
        self.color = color
        self.shape = shape
        self.contentMode = contentMode
    }

    // MARK: - Convenience Initializers

    /// Create icon container with SF Symbol
    init(
        sfSymbol: String,
        size: IconSize,
        color: Color? = nil
    ) {
        self.iconType = .sfSymbol(sfSymbol)
        self.size = size
        self.color = color
        self.shape = .none
        self.contentMode = .fit
    }

    /// Create icon container with custom icon
    init(
        customIcon: String,
        size: IconSize,
        color: Color? = nil,
        shape: IconShape = .none
    ) {
        self.iconType = .custom(customIcon)
        self.size = size
        self.color = color
        self.shape = shape
        self.contentMode = .fit
    }

    /// Create icon container with flag
    init(
        flag: String,
        size: IconSize,
        shape: IconShape = .circle
    ) {
        self.iconType = .flag(flag)
        self.size = size
        self.color = nil
        self.shape = shape
        self.contentMode = .fit
    }

    // MARK: - Body

    var body: some View {
        Group {
            if iconType.isSFSymbol {
                // SF Symbol
                Image(systemName: iconType.imageName)
                    .font(.system(size: size.dimension))
                    .if(color != nil) { view in
                        view.foregroundColor(color)
                    }
            } else {
                // Custom icon or flag
                // Always use .original for flags, team logos, and images
                // Only use .template for monochrome icons that need tinting
                Image(iconType.imageName)
                    .resizable()
                    .renderingMode(shouldUseOriginalRendering ? .original : .template)
                    .aspectRatio(contentMode: contentMode)
                    .if(shouldApplyTint) { view in
                        view.foregroundColor(color)
                    }
            }
        }
        .frame(width: size.dimension, height: size.dimension)
        .if(shape.clipShape != nil) { view in
            view.clipShape(shape.clipShape!)
        }
    }

    // MARK: - Rendering Logic

    /// Determine if icon should use original rendering (preserve colors)
    private var shouldUseOriginalRendering: Bool {
        switch iconType {
        case .flag:
            // Flags always preserve original colors
            return true
        case .custom:
            // Custom icons preserve colors when no tint is specified
            // This includes team logos, player images, multi-color icons
            return color == nil
        case .sfSymbol:
            return false
        }
    }

    /// Determine if tint color should be applied
    private var shouldApplyTint: Bool {
        // Only apply tint to custom icons when color is specified
        // Never tint flags or images
        if case .flag = iconType {
            return false
        }
        return color != nil
    }
}

// MARK: - View Extension for Conditional Modifier

extension View {
    @ViewBuilder
    func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}

// MARK: - AnyShape Helper

struct AnyShape: Shape {
    private let _path: (CGRect) -> Path

    init<S: Shape>(_ shape: S) {
        _path = { rect in
            shape.path(in: rect)
        }
    }

    func path(in rect: CGRect) -> Path {
        _path(rect)
    }
}

// MARK: - Preview

#Preview("Icon Container - All Sizes") {
    ScrollView {
        VStack(alignment: .leading, spacing: 24) {
            // SF Symbols - All sizes
            VStack(alignment: .leading, spacing: 12) {
                Text("SF Symbols - All Sizes")
                    .font(.headingM)
                    .foregroundColor(.brandSlateBlack500)

                LazyVGrid(columns: [
                    GridItem(.adaptive(minimum: 80))
                ], spacing: 16) {
                    iconSizeExample(.xxxs6, "star.fill")
                    iconSizeExample(.xxs8, "star.fill")
                    iconSizeExample(.xs10, "star.fill")
                    iconSizeExample(.xs12, "star.fill")
                    iconSizeExample(.s14, "star.fill")
                    iconSizeExample(.s16, "star.fill")
                    iconSizeExample(.s18, "star.fill")
                    iconSizeExample(.s20, "star.fill")
                    iconSizeExample(.m22, "star.fill")
                    iconSizeExample(.m24, "star.fill")
                    iconSizeExample(.m26, "star.fill")
                    iconSizeExample(.m28, "star.fill")
                    iconSizeExample(.l30, "star.fill")
                    iconSizeExample(.l32, "star.fill")
                    iconSizeExample(.l36, "star.fill")
                    iconSizeExample(.xl40, "star.fill")
                    iconSizeExample(.xl44, "star.fill")
                    iconSizeExample(.xl48, "star.fill")
                    iconSizeExample(.xxl56, "star.fill")
                    iconSizeExample(.xxl64, "star.fill")
                    iconSizeExample(.xxxl72, "star.fill")
                }
            }
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("Icon Container - Shapes") {
    VStack(spacing: 32) {
        VStack(alignment: .leading, spacing: 16) {
            Text("Flag Icons - Shapes")
                .font(.headingM)
                .foregroundColor(.brandSlateBlack500)

            HStack(spacing: 24) {
                VStack(spacing: 8) {
                    FSIconContainer(
                        flag: "England",
                        size: .m24,
                        shape: .circle
                    )
                    Text("Circle")
                        .font(.labelMRegular)
                        .foregroundColor(.greyC500)
                }

                VStack(spacing: 8) {
                    FSIconContainer(
                        flag: "England",
                        size: .m24,
                        shape: .roundedSquare(4)
                    )
                    Text("Rounded")
                        .font(.labelMRegular)
                        .foregroundColor(.greyC500)
                }

                VStack(spacing: 8) {
                    FSIconContainer(
                        flag: "England",
                        size: .m24,
                        shape: .none
                    )
                    Text("None")
                        .font(.labelMRegular)
                        .foregroundColor(.greyC500)
                }
            }
        }

        VStack(alignment: .leading, spacing: 16) {
            Text("Custom Icons - Colors")
                .font(.headingM)
                .foregroundColor(.brandSlateBlack500)

            HStack(spacing: 24) {
                VStack(spacing: 8) {
                    FSIconContainer(
                        sfSymbol: "heart.fill",
                        size: .m24,
                        color: .brandRed500
                    )
                    Text("Red")
                        .font(.labelMRegular)
                        .foregroundColor(.greyC500)
                }

                VStack(spacing: 8) {
                    FSIconContainer(
                        sfSymbol: "star.fill",
                        size: .m24,
                        color: .yellow
                    )
                    Text("Yellow")
                        .font(.labelMRegular)
                        .foregroundColor(.greyC500)
                }

                VStack(spacing: 8) {
                    FSIconContainer(
                        sfSymbol: "checkmark.circle.fill",
                        size: .m24,
                        color: .green
                    )
                    Text("Green")
                        .font(.labelMRegular)
                        .foregroundColor(.greyC500)
                }
            }
        }
    }
    .padding()
    .background(Color.greyA200)
}

#Preview("Icon Container - Common UI Icons") {
    VStack(spacing: 24) {
        // Navigation icons
        VStack(alignment: .leading, spacing: 16) {
            Text("Navigation Icons")
                .font(.headingM)
                .foregroundColor(.brandSlateBlack500)

            HStack(spacing: 24) {
                FSIconContainer(sfSymbol: "chevron.left", size: .s16, color: .brandSlateBlack500)
                FSIconContainer(sfSymbol: "chevron.right", size: .xs12, color: .greyC500)
                FSIconContainer(sfSymbol: "chevron.down", size: .xs12, color: .greyC500)
                FSIconContainer(sfSymbol: "chevron.up", size: .xs12, color: .greyC500)
            }
        }

        // Action icons
        VStack(alignment: .leading, spacing: 16) {
            Text("Action Icons")
                .font(.headingM)
                .foregroundColor(.brandSlateBlack500)

            HStack(spacing: 24) {
                FSIconContainer(sfSymbol: "square.and.arrow.up", size: .s20, color: .brandSlateBlack500)
                FSIconContainer(sfSymbol: "magnifyingglass", size: .s20, color: .brandSlateBlack500)
                FSIconContainer(sfSymbol: "bell", size: .s20, color: .brandSlateBlack500)
                FSIconContainer(sfSymbol: "person.circle", size: .s20, color: .brandSlateBlack500)
            }
        }

        // Status icons
        VStack(alignment: .leading, spacing: 16) {
            Text("Status Icons")
                .font(.headingM)
                .foregroundColor(.brandSlateBlack500)

            HStack(spacing: 24) {
                FSIconContainer(sfSymbol: "star.fill", size: .s16, color: .yellow)
                FSIconContainer(sfSymbol: "heart.fill", size: .s16, color: .brandRed500)
                FSIconContainer(sfSymbol: "checkmark.circle.fill", size: .s16, color: .green)
                FSIconContainer(sfSymbol: "xmark.circle.fill", size: .s16, color: .red)
            }
        }
    }
    .padding()
    .background(Color.greyA200)
}

// MARK: - Helper Function

private func iconSizeExample(_ size: FSIconContainer.IconSize, _ symbol: String) -> some View {
    VStack(spacing: 4) {
        FSIconContainer(
            sfSymbol: symbol,
            size: size,
            color: .brandRed500
        )
        Text("\(Int(size.dimension))px")
            .font(.labelSRegular)
            .foregroundColor(.greyC500)
    }
}
