# Icon Standards

## Design System Rule: FSIconContainer

**All icons in the FlashScore app MUST use the `FSIconContainer` component.**

This ensures consistent sizing, proper rendering, and maintainable code across the entire application.

## Why This Rule Exists

1. **Consistency**: All icons follow the same sizing system
2. **Maintainability**: Centralized icon rendering logic
3. **Design System Compliance**: Enforces multiples-of-2 sizing
4. **Accessibility**: Consistent touch targets and visual hierarchy
5. **Performance**: Optimized rendering and caching

## Icon Size Scale

All icon sizes are **multiples of 2**, ranging from **6px to 72px**:

```swift
.xxxs6   // 6x6   - Minimal decorative icons
.xxs8    // 8x8   - Tiny indicators
.xs10    // 10x10 - Small indicators
.xs12    // 12x12 - Small UI icons (chevrons, arrows)
.s14     // 14x14 - Small icons
.s16     // 16x16 - Standard small icons
.s18     // 18x18 - Medium-small icons
.s20     // 20x20 - Standard action icons
.m22     // 22x22 - Medium icons
.m24     // 24x24 - Standard medium icons (flags, badges)
.m26     // 26x26 - Large medium icons
.m28     // 28x28 - Extra medium icons
.l30     // 30x30 - Large icons
.l32     // 32x32 - Standard large icons
.l36     // 36x36 - Extra large icons
.xl40    // 40x40 - Extra extra large
.xl44    // 44x44 - Touch target icons
.xl48    // 48x48 - Large touch targets
.xxl56   // 56x56 - Hero icons
.xxl64   // 64x64 - Extra large hero icons
.xxxl72  // 72x72 - Maximum icon size
```

## Usage Examples

### SF Symbols (System Icons)

```swift
// Navigation chevron
FSIconContainer(
    sfSymbol: "chevron.right",
    size: .xs12,
    color: .greyC500
)

// Action icon
FSIconContainer(
    sfSymbol: "square.and.arrow.up",
    size: .s20,
    color: .brandSlateBlack500
)

// Status icon
FSIconContainer(
    sfSymbol: "star.fill",
    size: .s16,
    color: .yellow
)
```

### Custom Icons

```swift
// Custom icon from Assets
FSIconContainer(
    customIcon: "custom-icon-name",
    size: .m24,
    color: .brandRed500
)

// With shape clipping
FSIconContainer(
    customIcon: "logo",
    size: .l32,
    shape: .roundedSquare(8)
)
```

### Flag Icons

```swift
// Circular flag
FSIconContainer(
    flag: "England",
    size: .m24,
    shape: .circle
)

// Rounded square flag
FSIconContainer(
    flag: "France",
    size: .l32,
    shape: .roundedSquare(4)
)
```

## Icon Type Guidelines

### Navigation Icons (12px - 16px)
- Chevrons, arrows, back buttons
- Use: `.xs12` or `.s16`

### Action Icons (20px - 24px)
- Share, search, profile, settings
- Use: `.s20` or `.m24`

### Status Icons (16px - 20px)
- Stars, hearts, checkmarks, indicators
- Use: `.s16` or `.s20`

### Flag Icons (24px - 32px)
- Country/league flags
- Use: `.m24` or `.l32`
- Always use `.circle` shape

### Decorative Icons (6px - 10px)
- Minimal indicators, badges
- Use: `.xxxs6` to `.xs10`

### Touch Target Icons (44px - 48px)
- Primary action buttons, FABs
- Use: `.xl44` or `.xl48`

## Shapes

```swift
.none                    // No clipping
.circle                  // Circular clip (ideal for flags, avatars)
.roundedSquare(radius)   // Rounded rectangle with custom radius
```

## Migration Guide

### ❌ DON'T DO THIS:

```swift
// BAD: Direct Image usage
Image(systemName: "chevron.right")
    .font(.system(size: 12))
    .foregroundColor(.gray)

// BAD: Custom sizing
Image("flag")
    .resizable()
    .frame(width: 23, height: 23)  // Not a multiple of 2!

// BAD: Manual clipping
Image("flag")
    .clipShape(Circle())
    .frame(width: 25, height: 25)  // Not standardized!
```

### ✅ DO THIS:

```swift
// GOOD: FSIconContainer with standard size
FSIconContainer(
    sfSymbol: "chevron.right",
    size: .xs12,
    color: .greyC500
)

// GOOD: Flag with proper size
FSIconContainer(
    flag: "England",
    size: .m24,
    shape: .circle
)

// GOOD: Custom icon with standardized sizing
FSIconContainer(
    customIcon: "logo",
    size: .l32,
    color: .brandRed500
)
```

## Component Locations

- **Component**: `DesignSystem/Components/Primitives/FSIconContainer.swift`
- **Documentation**: `ICON_STANDARDS.md` (this file)

## Examples in Codebase

### FSCompetitionHeader
```swift
// Flag icon (24px circle)
FSIconContainer(
    flag: flagIcon,
    size: .m24,
    shape: .circle
)

// Chevron (12px)
FSIconContainer(
    sfSymbol: "chevron.right",
    size: .xs12,
    color: .greyA500
)
```

## Enforcement

1. **Code Reviews**: All new icons must use FSIconContainer
2. **Migration**: Gradually migrate existing Image() calls
3. **No Exceptions**: Custom sizing is not allowed without design system approval
4. **Testing**: Component has comprehensive previews showing all sizes

## Quick Reference

| Size | Pixels | Use Case |
|------|--------|----------|
| xxxs6 | 6x6 | Minimal decorative |
| xxs8 | 8x8 | Tiny indicators |
| xs10 | 10x10 | Small indicators |
| xs12 | 12x12 | Small UI (chevrons) |
| s16 | 16x16 | Standard small |
| s20 | 20x20 | Action icons |
| m24 | 24x24 | Medium (flags) |
| l32 | 32x32 | Large icons |
| xl44 | 44x44 | Touch targets |
| xxl64 | 64x64 | Hero icons |
| xxxl72 | 72x72 | Maximum size |

---

**Remember**: When in doubt, use FSIconContainer. It's the only approved way to render icons in the FlashScore app.
