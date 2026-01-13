# FlashScore Icon Asset Rules

**Last Updated**: 2026-01-13

## 🚨 CRITICAL RULE: No SF Symbols - Use Asset Icons Only

**NEVER use SF Symbols in FlashScore. ALWAYS use icons from Assets.xcassets/Icons/**

When writing code that references icons, you MUST:

1. **Check the actual icon name** in `Assets.xcassets/Icons/` directory
2. **Use the exact name** as it appears (case-sensitive, with hyphens)
3. **Never use SF Symbols** (Image(systemName:))
4. **Use fallback placeholder** if no matching icon exists

---

## ❌ WRONG Examples - SF Symbols

```swift
// NEVER DO THIS - Using SF Symbols
Image(systemName: "star.fill")                    // ❌ Forbidden
Image(systemName: "calendar")                     // ❌ Forbidden
Image(systemName: "sportscourt.fill")            // ❌ Forbidden
Image(systemName: "bell")                        // ❌ Forbidden

FSIconContainer(sfSymbol: "star.fill", size: .s16)  // ❌ Still wrong!
```

---

## ✅ CORRECT Examples - Asset Icons

```swift
// ALWAYS use FSIconContainer with customIcon
FSIconContainer(customIcon: "calendar", size: .s16)           // ✅ Correct
FSIconContainer(customIcon: "sport-soccer", size: .s14)       // ✅ Correct
FSIconContainer(customIcon: "ai-prediction", size: .s14)      // ✅ Correct
FSIconContainer(customIcon: "icon-bell", size: .s16)          // ✅ Correct
```

---

## Icon Naming Convention

### Standard Pattern:
- **Format**: `lowercase-with-hyphens`
- **Examples**: `sport-soccer`, `icon-bell`, `ai-prediction`
- **Prefix patterns**:
  - `sport-*` → Sport-related icons
  - `icon-*` → General UI icons
  - `ai-*` → AI/prediction icons

---

## Known Available Icons

### Sport Icons:
- `sport-soccer` ⚽ - Soccer/football ball
- `sport-basketball` 🏀 - Basketball
- `sport-hockey` 🏒 - Hockey puck/stick
- `sport-tennis` 🎾 - Tennis ball
- `sport-baseball` ⚾ - Baseball

### UI Icons:
- `icon-bell` 🔔 - Notification bell
- `icon-calendar` 📅 - Calendar/schedule
- `icon-info` ℹ️ - Information
- `icon-settings` ⚙️ - Settings gear
- `icon-search` 🔍 - Search magnifier
- `icon-filter` 🔽 - Filter/sort
- `icon-share` 📤 - Share
- `icon-favorite` ⭐ - Star/favorite
- `icon-menu` ≡ - Menu hamburger

### Match/Event Icons:
- `icon-whistle` - Match official/referee
- `icon-goal` - Goal scored
- `icon-corner` - Corner kick
- `icon-penalty` - Penalty kick
- `icon-card-yellow` - Yellow card
- `icon-card-red` - Red card
- `icon-substitution` - Player substitution

### Special Icons:
- `ai-prediction` ✨ - AI/ML prediction badge (multi-color gradient)
- `high-performance` - Performance/trending icon
- `icon-live` - Live indicator
- `icon-video` - Video/replay

### Navigation Icons:
- `icon-home` - Home
- `icon-matches` - Matches list
- `icon-standings` - League table
- `icon-news` - News/articles
- `icon-profile` - User profile

---

## Icon Selection Workflow

### Before Using an Icon:

1. **Identify the context**:
   - What is this icon representing?
   - Is it a sport, action, status, navigation?

2. **Search Assets directory**:
   ```bash
   # Search for soccer-related icons
   ls Assets.xcassets/Icons/ | grep -i soccer

   # Search for calendar icons
   ls Assets.xcassets/Icons/ | grep -i calendar
   ```

3. **Use exact asset name**:
   ```swift
   // Found: "sport-soccer.imageset"
   FSIconContainer(customIcon: "sport-soccer", size: .s14)
   ```

4. **If no match, use fallback**:
   ```swift
   // No "sport-volleyball" icon found
   FSIconContainer(customIcon: "calendar", size: .s16)  // TODO: Replace with volleyball icon
   ```

---

## Default Fallback Placeholder

**If no exact match exists, use:**

```swift
// Generic fallback for any missing icon:
FSIconContainer(customIcon: "calendar", size: .s16)  // TODO: Replace with actual [IconName]
```

**Why "calendar"?**
- Generic enough for any context
- Clearly indicates placeholder (obvious it's not the real icon)
- Always available in assets
- Easy to spot in UI during development

---

## Common Icon Use Cases

### 1. Sport Identification
```swift
// ✅ Correct - use sport icon from assets
FSIconContainer(customIcon: "sport-soccer", size: .s14)

// ❌ Wrong - SF Symbol
Image(systemName: "sportscourt.fill")
```

### 2. Match Events
```swift
// ✅ Correct - use custom goal icon
FSIconContainer(customIcon: "icon-goal", size: .s16)

// ❌ Wrong - SF Symbol
Image(systemName: "circle.fill")
```

### 3. Navigation
```swift
// ✅ Correct - use custom navigation icon
FSIconContainer(customIcon: "icon-home", size: .m24)

// ❌ Wrong - SF Symbol
Image(systemName: "house.fill")
```

### 4. AI/Predictions
```swift
// ✅ Correct - use ai-prediction (preserves gradient!)
FSIconContainer(customIcon: "ai-prediction", size: .s14)

// ❌ Wrong - SF Symbol
Image(systemName: "sparkles")
```

---

## Special Cases

### Multi-Color Icons
Some icons have gradients/multiple colors (e.g., `ai-prediction`):

```swift
// ✅ Correct - no color parameter preserves gradient
FSIconContainer(customIcon: "ai-prediction", size: .s14)

// ❌ Wrong - color parameter overrides gradient
FSIconContainer(customIcon: "ai-prediction", size: .s14, color: .blue)
```

**Rule**: If icon has multiple colors, DON'T pass a color parameter.

---

## Icon Size Standards

Always use predefined sizes from `FSIconContainer.IconSize`:

```swift
// ✅ Standard sizes
.s14        // 14×14 - Small UI icons, AI badge
.s16        // 16×16 - Team logos, general icons
.s20        // 20×20 - Larger UI elements
.m24        // 24×24 - Navigation, tabs
.l32        // 32×32 - Large buttons

// ❌ Don't use custom sizes unless absolutely necessary
FSIconContainer(customIcon: "calendar", size: .custom(17))  // Avoid!
```

---

## Validation Checklist

Before committing code with icons:

- [ ] No SF Symbols used (`Image(systemName:)`)
- [ ] All icons use `FSIconContainer`
- [ ] Icon names match Assets.xcassets/Icons/ exactly
- [ ] Fallback placeholder (`calendar`) used if icon missing
- [ ] TODO comment added for any placeholders
- [ ] Predefined sizes used (not custom)
- [ ] Multi-color icons don't have color override

---

## Common Mistakes

| ❌ Wrong | ✅ Correct | Reason |
|---------|-----------|---------|
| `Image(systemName: "star")` | `FSIconContainer(customIcon: "icon-favorite", ...)` | No SF Symbols |
| `"sport soccer"` | `"sport-soccer"` | No spaces, use hyphens |
| `"SportSoccer"` | `"sport-soccer"` | Lowercase with hyphens |
| `"soccer"` | `"sport-soccer"` | Use full asset name |
| `"icon_calendar"` | `"calendar"` or `"icon-calendar"` | Check actual name |
| No size specified | `size: .s16` | Always specify size |

---

## Why No SF Symbols?

**Reasons**:

1. **Brand Consistency** - FlashScore has custom-designed icons that match brand guidelines
2. **Multi-color Support** - SF Symbols are monochrome; our icons can have gradients (e.g., AI badge)
3. **Licensing** - Full control over icon assets
4. **Customization** - We can modify icons as needed
5. **Design System** - Enforces consistent icon set across app

**Exception**: NONE. Never use SF Symbols in FlashScore.

---

## Icon Request Process

**If you need an icon that doesn't exist:**

1. **Use fallback placeholder**:
   ```swift
   FSIconContainer(customIcon: "calendar", size: .s16)  // TODO: Need volleyball icon
   ```

2. **Add TODO comment** explaining what icon is needed

3. **Submit request** to design team with:
   - Icon purpose/context
   - Preferred size(s)
   - Where it will be used
   - Any style requirements

4. **Once icon added**:
   - Update code with real icon name
   - Remove TODO comment
   - Test visual appearance

---

## Icon Audit Commands

### List All Available Icons:
```bash
ls Assets.xcassets/Icons/*.imageset | sed 's|.*/||' | sed 's/.imageset//'
```

### Search for Specific Icon:
```bash
ls Assets.xcassets/Icons/ | grep -i "soccer"
```

### Find Icon Usage in Code:
```bash
grep -r 'customIcon: "sport-' . --include="*.swift"
```

### Find SF Symbol Violations:
```bash
grep -r 'Image(systemName:' . --include="*.swift"
# Should return NO results!
```

---

## Quick Reference

### Template for Icon Usage:
```swift
FSIconContainer(
    customIcon: "[icon-name-from-assets]",  // Exact name, lowercase-with-hyphens
    size: .[predefined-size]                 // .s14, .s16, .m24, etc.
)

// With color (only for monochrome icons):
FSIconContainer(
    customIcon: "[icon-name]",
    size: .[size],
    color: Color.[token]                     // Use design token
)
```

### Fallback Template:
```swift
FSIconContainer(
    customIcon: "calendar",
    size: .s16
)
// TODO: Replace with actual [purpose] icon (e.g., volleyball, whistle, etc.)
```

---

## Real-World Examples

### Match Insights:
```swift
// Sport icon for match prediction
FSIconContainer(customIcon: "sport-soccer", size: .s14)

// AI badge (multi-color)
FSIconContainer(customIcon: "ai-prediction", size: .s14)
```

### Navigation:
```swift
// Tab bar icons
FSIconContainer(customIcon: "icon-home", size: .m24)
FSIconContainer(customIcon: "icon-matches", size: .m24)
FSIconContainer(customIcon: "icon-standings", size: .m24)
```

### Match Events:
```swift
// Goal scored
FSIconContainer(customIcon: "icon-goal", size: .s16, color: .brandRed500)

// Yellow card
FSIconContainer(customIcon: "icon-card-yellow", size: .s16)
```

---

**Rule enforcement**: This is a CRITICAL rule. Using SF Symbols or wrong icon names causes:
- ❌ Brand inconsistency
- ❌ Missing icons in production
- ❌ Design system violations
- ❌ Multi-color icons rendered incorrectly

**Zero tolerance**: Never use SF Symbols. Always use Assets icons with FSIconContainer.
