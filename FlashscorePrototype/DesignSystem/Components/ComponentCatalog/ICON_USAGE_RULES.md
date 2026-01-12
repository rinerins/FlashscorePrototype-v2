# Icon Usage Rules - FlashScore Design System

**Last Updated**: 2026-01-12
**Status**: MANDATORY - All developers and AI assistants must follow these rules

---

## 🚨 CRITICAL RULE: NO SF SYMBOLS

**NEVER use SF Symbols (`Image(systemName:)`) in FlashScore components.**

**ONLY use asset icons from the project's Assets catalog.**

---

## Why No SF Symbols?

1. **Brand Consistency**: FlashScore has custom-designed icons that match our brand identity
2. **Cross-Platform**: SF Symbols are iOS-only; we need consistent assets across platforms
3. **Design Control**: We need exact control over icon appearance, sizing, and styling
4. **Legal/Licensing**: Custom assets ensure we own all visual elements

---

## Component to Use: FSIconContainer

All icons in the FlashScore app MUST use the `FSIconContainer` component.

### Location
`DesignSystem/Components/Primitives/FSIconContainer.swift`

### Purpose
Enforces standardized icon sizing and ensures only asset icons are used.

---

## Correct Usage

### ✅ DO: Use Asset Icons

```swift
// Custom icon from Assets
FSIconContainer(
    customIcon: "high-performance",
    size: .s16,
    color: .brandSlateBlack500
)

// Team logo
FSIconContainer(
    customIcon: "Real",
    size: .s16
)

// Sport icon
FSIconContainer(
    customIcon: "soccer",
    size: .s14,
    color: .brandSlateBlack500
)

// AI prediction icon
FSIconContainer(
    customIcon: "ai-prediction",
    size: .s14,
    color: .brandSlateBlack500
)
```

### ❌ DON'T: Use SF Symbols

```swift
// ❌ WRONG - Never use SF Symbols
Image(systemName: "star.fill")

// ❌ WRONG - Never use SF Symbols in FSIconContainer
FSIconContainer(
    sfSymbol: "star.fill",  // This exists but should NEVER be used
    size: .s16,
    color: .yellow
)

// ❌ WRONG - Never use system icons
Image(systemName: "chevron.right")
    .font(.system(size: 16))
```

---

## Available Asset Icons

Icons are stored in `Assets.xcassets/Icons/`

### Common Icons:
- `soccer` - Soccer/football icon
- `high-performance` - Performance indicator
- `ai-prediction` - AI insights indicator
- `tennis` - Tennis icon
- `basketball` - Basketball icon
- `hockey` - Hockey icon
- (Add more as they're added to the project)

### How to Find Available Icons:
1. Check `Assets.xcassets/Icons/` directory
2. Icon names are the `.imageset` folder names without the extension
3. Example: `soccer.imageset` → use `"soccer"`

---

## FSIconContainer API

### Icon Sizes

Standardized sizes (all multiples of 2):

```swift
enum IconSize {
    case xxxs6      // 6x6
    case xxs8       // 8x8
    case xs10       // 10x10
    case xs12       // 12x12
    case s14        // 14x14 ← Common for UI icons
    case s16        // 16x16 ← Common for team logos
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
}
```

### Initialization Options

```swift
// Custom icon with optional color
FSIconContainer(
    customIcon: String,
    size: IconSize,
    color: Color? = nil,
    shape: IconShape = .none
)

// Team logo/flag with shape
FSIconContainer(
    flag: String,
    size: IconSize,
    shape: IconShape = .circle
)
```

### Shapes

```swift
enum IconShape {
    case none                          // No clipping
    case circle                        // Circular clip (for flags/logos)
    case roundedSquare(CGFloat)       // Rounded rectangle
}
```

---

## Common Patterns

### Match Insight Icons

```swift
// Leading icon with color
.withBoldText(
    leadingIcon: .icon("soccer", size: .s14, color: .brandSlateBlack500),
    boldParts: ["Match prediction"],
    regularParts: [" data here."]
)

// Team logo (no color)
.withTeamLogo(
    team: "Real",
    boldParts: ["Madrid"],
    regularParts: [" scored 3 goals."]
)

// Trailing AI prediction icon
showTrailingIcon: true  // Uses "ai-prediction" asset
```

### Button Icons

```swift
Button {
    // Action
} label: {
    HStack(spacing: 6) {
        Text("Show more")
            .font(.subtitle2Bold)
        FSIconContainer(
            customIcon: "chevron-down",
            size: .s14,
            color: .brandSlateBlack500
        )
    }
}
```

### Navigation Icons

```swift
HStack {
    FSIconContainer(
        customIcon: "arrow-left",
        size: .s16,
        color: .brandSlateBlack500
    )
    Text("Back")
}
```

---

## Exception Cases

### No Exceptions

There are **ZERO exceptions** to the "no SF Symbols" rule.

Every icon in the app must be:
1. From the Assets catalog
2. Wrapped in `FSIconContainer`
3. Using a defined size from `IconSize` enum

---

## Migration Guide

If you find SF Symbols in existing code:

### Step 1: Identify the SF Symbol
```swift
// Old code
Image(systemName: "star.fill")
```

### Step 2: Find or Create Asset Equivalent
- Check `Assets.xcassets/Icons/` for existing icon
- If not available, request from design team
- Add to `Assets.xcassets/Icons/[name].imageset`

### Step 3: Replace with FSIconContainer
```swift
// New code
FSIconContainer(
    customIcon: "star-filled",
    size: .s16,
    color: .yellow
)
```

---

## Adding New Icons

### Process:
1. **Receive icon** from design team (PNG or SVG)
2. **Add to Assets**: `Assets.xcassets/Icons/[icon-name].imageset`
3. **Name consistently**: Use kebab-case (e.g., `ai-prediction`, `high-performance`)
4. **Document**: Add to "Available Asset Icons" section above
5. **Use**: Reference by name in `FSIconContainer`

### Naming Convention:
- Kebab-case: `icon-name`, not `IconName` or `icon_name`
- Descriptive: `high-performance` not `perf`
- Avoid generic names: `soccer` not `ball`

---

## Enforcement

### For Developers:
- All pull requests will be reviewed for SF Symbol usage
- Code containing `Image(systemName:)` will be rejected
- Use linter rules to catch violations (if available)

### For AI Assistants:
- NEVER suggest `Image(systemName:)` in code examples
- ALWAYS use `FSIconContainer` with asset icons
- If unsure about icon name, use placeholder like `"icon-name"` with comment

---

## Component-Specific Rules

### FSMatchInsight
- **Leading icons**: ONLY asset icons via `.icon()` or `.teamLogo()`
- **Trailing icon**: ONLY `"ai-prediction"` asset
- **Never**: SF Symbols

### FSMatchScoreBox
- **Team logos**: Asset icons only
- **Flag icons**: Asset icons only
- **Never**: SF Symbols

### FSButton
- **Icons**: Asset icons only via `FSIconContainer`
- **Never**: SF Symbols

### All Components
- Default rule applies: **NO SF SYMBOLS**

---

## Quick Reference

| ❌ WRONG | ✅ CORRECT |
|----------|------------|
| `Image(systemName: "star.fill")` | `FSIconContainer(customIcon: "star-filled", size: .s16)` |
| `Image(systemName: "chevron.down")` | `FSIconContainer(customIcon: "chevron-down", size: .s14)` |
| `Image(systemName: "soccerball")` | `FSIconContainer(customIcon: "soccer", size: .s14)` |
| `.sfSymbol("heart.fill", ...)` | `.icon("heart-filled", size: .s16, color: .red)` |

---

## FAQs

**Q: What if I need an icon that doesn't exist in Assets?**
A: Request it from the design team. Never use SF Symbols as a temporary solution.

**Q: Can I use SF Symbols for prototyping?**
A: No. Always use asset icons, even in prototypes.

**Q: What about system icons like navigation arrows?**
A: We have custom arrow icons in Assets. Use those.

**Q: Why does `FSIconContainer` have an `sfSymbol` option?**
A: For backward compatibility only. It should NEVER be used in new code.

**Q: Can I use SF Symbols in non-UI code (like for data)?**
A: This rule applies to UI only. Backend/data code is not affected.

---

## Summary

🚨 **ONE RULE TO REMEMBER:**

**NEVER USE SF SYMBOLS. ONLY USE ASSET ICONS VIA FSIconContainer.**

---

**Maintained By**: Design System Team
**Questions**: Contact design-system@flashscore.com
