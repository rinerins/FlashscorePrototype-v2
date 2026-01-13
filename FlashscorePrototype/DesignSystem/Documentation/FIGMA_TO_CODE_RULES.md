# Figma to Code Implementation Rules

**Last Updated**: 2026-01-13

## 🚨 CRITICAL RULES

### Rule 1: Always Verify Icon Names from Figma

**Context**: When implementing Figma designs via MCP, icon names MUST match exactly what's specified in the design, not what seems "similar" or "close enough".

### Rule 2: Follow Figma Naming + Track FS Prefix Mapping

**Context**: Figma component names must be preserved in SwiftUI implementation (with "FS" prefix). Track the mapping to recognize components in future designs.

**Pattern**:
```
Figma: "Match/Prediction"
SwiftUI: "FSMatchPrediction"

Mapping: Match/Prediction → FSMatchPrediction
```

**Why This Matters**:
- When you see "Match/Prediction" in a future Figma design, you know it maps to `FSMatchPrediction` (already implemented)
- Prevents duplicate implementations of the same component
- Maintains consistency between Figma and codebase

**Component Name Mapping Table** (Maintain this):

| Figma Component Name | SwiftUI Implementation | File Location |
|---------------------|------------------------|---------------|
| `Match/Prediction` | `FSMatchPrediction` | `Widgets/FSMatchPrediction.swift` |
| `Rows/MatchInsights` | `FSMatchInsight` | `Widgets/FSMatchInsight.swift` |
| `Odds/Widget` | `FSOddsWidget` | `Widgets/FSOddsWidget.swift` |
| `Icon Container` | `FSIconContainer` | `Primitives/FSIconContainer.swift` |
| `Badges/Live` | `FSBadge` (variant: .live) | `Primitives/FSBadge.swift` |

**Naming Convention**:
- **Figma**: `Category/Subcategory/ComponentName`
- **SwiftUI**: `FS + ComponentName` (PascalCase)
- **Prefix Rule**: Always add "FS" (FlashScore) prefix to avoid naming conflicts

**Examples**:
```
Figma: "Match/Prediction"           → FSMatchPrediction
Figma: "Rows/MatchInsights"         → FSMatchInsight
Figma: "Odds/Widget"                → FSOddsWidget
Figma: "Headers/List/Section"       → FSListSectionHeader
Figma: "Badges/Live"                → FSBadge (with .live variant)
Figma: "Button/Primary"             → FSButton (with .primary style)
```

---

## The Problem

**Real Example of What Went Wrong**:

Figma MCP Output said:
```html
<div data-name="Icon / Sport / Bandy">
```

But the code used:
```swift
.sportIcon("sport-soccer")  // ❌ WRONG - Used soccer instead of bandy
```

**Why this happened**:
1. Assumed existing code was correct without verification
2. Didn't carefully read the Figma MCP component names
3. Didn't cross-reference icon names with Assets library
4. Used a "similar" sport icon instead of the exact one specified

---

## ✅ CORRECT Workflow: Figma to Code

### Step 1: Read Figma MCP Output Carefully

When you receive Figma MCP output, **always** look for icon component names:

```html
<div data-name="Icon / Sport / Bandy" data-node-id="54148:14555">
```

**Extract the icon type**:
- `"Icon / Sport / Bandy"` → This is a **bandy** icon (ice hockey with crossed sticks)
- `"Icon / Sport / Soccer"` → This is a **soccer** icon
- `"Icon / Action / Search"` → This is a **search** icon

---

### Step 2: Map Figma Icon Name to Asset Name

**Figma naming convention** → **Asset naming convention**

| Figma Component Name | Asset Icon Name | Notes |
|---------------------|-----------------|-------|
| `Icon / Sport / Bandy` | `sport-bandy` | Bandy/ice hockey with crossed sticks |
| `Icon / Sport / Soccer` | `sport-soccer` | Soccer ball |
| `Icon / Sport / Ice Hockey` | `sport-ice-hockey` | Ice hockey |
| `Icon / Sport / Field Hockey` | `sport-field-hockey` | Field hockey |
| `Icon / Action / Search` | `action-search` | Search magnifying glass |
| `Icon / Navigation / Back` | `action-navigation-back` | Back chevron |

**Mapping pattern**:
```
Figma: "Icon / [Category] / [Name]"
Asset: "[category]-[name]"

Examples:
- "Icon / Sport / Bandy" → "sport-bandy"
- "Icon / Action / Search" → "action-search"
- "Icon / Navigation / Back" → "action-navigation-back"
```

---

### Step 3: Verify Icon Exists in Assets

**Before using an icon name in code**:

1. Check FSIconNames.swift constants
2. Or search Assets.xcassets/Icons/ directory
3. Use exact asset name (case-sensitive, with hyphens)

**Available Sport Icons** (complete list):
```swift
// Full list of 34 sport icons in Assets:
sport-american-football
sport-aussie-rules
sport-badminton
sport-bandy              // ← The one from Figma example
sport-baseball
sport-basketball
sport-beach-football
sport-beach-volleyball
sport-boxing
sport-cricket
sport-cycling
sport-darts
sport-esports
sport-field-hockey
sport-floorball
sport-futsal
sport-golf
sport-handball
sport-horse-racing
sport-ice-hockey
sport-kabaddi
sport-mma
sport-motorsport
sport-netball
sport-pesapallo
sport-rugby-league
sport-rugby-union
sport-snooker
sport-soccer
sport-table-tennis
sport-tennis
sport-volleyball
sport-water-polo
sport-winter-sports
```

---

### Step 4: Implement with Exact Icon Name

```swift
// ✅ CORRECT - Verified from Figma MCP output
FSMatchInsight(
    rows: [
        .init(
            leadingIcon: .sportIcon("sport-bandy"),  // Exact match from Figma
            text: .init([...])
        )
    ]
)

// ❌ WRONG - Guessing or using "similar" icon
FSMatchInsight(
    rows: [
        .init(
            leadingIcon: .sportIcon("sport-soccer"),  // Wrong sport!
            text: .init([...])
        )
    ]
)
```

---

## NEVER Assumptions Checklist

When implementing Figma designs, **NEVER assume**:

- ❌ "This existing code is probably correct"
- ❌ "Soccer is close enough to bandy"
- ❌ "The icon doesn't matter that much"
- ❌ "I'll just use a similar icon"

**ALWAYS verify**:

- ✅ Read Figma MCP output component names
- ✅ Map Figma icon name to exact asset name
- ✅ Check icon exists in Assets.xcassets/Icons/
- ✅ Use exact icon name specified in design

---

## Implementation Workflow

```
1. GET FIGMA DESIGN
   ↓
2. CALL mcp__figma-desktop__get_design_context
   ↓
3. READ THE OUTPUT CAREFULLY
   - Note Figma component name (e.g., "Match/Streaming/Widget")
   - Note all icon component names
   - Note all text content
   - Note all colors and spacing
   ↓
4. CHECK COMPONENT MAPPING TABLE
   - Is this component already implemented?
   - If YES: Reuse existing component (e.g., FSMatchPrediction)
   - If NO: Continue to step 5
   ↓
5. FOR EACH ICON:
   a. Extract icon name from data-name attribute
   b. Map Figma name → Asset name
   c. Verify asset exists in Assets.xcassets/Icons/
   d. Use EXACT asset name in code
   ↓
6. IMPLEMENT CODE
   - Create component with "FS" prefix
   - Follow Figma naming structure
   ↓
7. UPDATE MAPPING TABLE
   - Add new entry: Figma name → SwiftUI name → File location
   - Update FIGMA_TO_CODE_RULES.md mapping table
   ↓
8. VERIFY IMPLEMENTATION
   - Double-check icon names match Figma
   - Cross-reference with screenshot
   - Test in preview
   - Verify component name mapping is documented
```

---

## Common Mistakes & Fixes

### Mistake 1: Using Similar Icon

**Wrong**:
```swift
// Figma says "Bandy" but code uses "Soccer"
.sportIcon("sport-soccer")  // ❌
```

**Correct**:
```swift
// Use exact icon from Figma
.sportIcon("sport-bandy")  // ✅
```

---

### Mistake 2: Guessing Icon Names

**Wrong**:
```swift
// Guessing the asset name
.sportIcon("hockey")           // ❌ Wrong name
.sportIcon("sport-hockey")     // ❌ Doesn't exist
.sportIcon("ice-hockey")       // ❌ Missing prefix
```

**Correct**:
```swift
// Verified asset name
.sportIcon("sport-ice-hockey")  // ✅ Exact match in Assets
```

---

### Mistake 3: Not Reading Figma Output

**Wrong**:
```swift
// Didn't check Figma MCP output, assumed existing code was right
// (copies old code without verification)
```

**Correct**:
```swift
// Read Figma MCP output first:
// data-name="Icon / Sport / Bandy"
// Then map to asset: "sport-bandy"
.sportIcon("sport-bandy")  // ✅
```

---

## Validation Commands

### Check if Icon Exists:
```bash
# List all available icons
ls Assets.xcassets/Icons/*.imageset | sed 's/.*\///' | sed 's/.imageset$//'

# Search for specific icon
ls Assets.xcassets/Icons/ | grep -i "bandy"
ls Assets.xcassets/Icons/ | grep -i "hockey"
```

### Check FSIconNames.swift:
```bash
grep -i "bandy" DesignSystem/Tokens/FSIconNames.swift
```

---

## Rule Enforcement

### Before Committing Code:

- [ ] Read Figma MCP output component names
- [ ] Verified all icon names match Figma design
- [ ] Checked icons exist in Assets.xcassets/Icons/
- [ ] Used exact asset names (no guessing)
- [ ] Tested preview matches Figma screenshot

### Code Review Checklist:

- [ ] Icon names match Figma component names
- [ ] No "similar but wrong" icons used
- [ ] All sport icons verified against Assets
- [ ] No assumptions made about existing code

---

## Why This Matters

**Design Consistency**: Using wrong icons breaks the design system
**User Experience**: Wrong sport icon confuses users (bandy ≠ soccer)
**Brand Trust**: Attention to detail shows quality
**Development Speed**: Prevents rework from corrections

---

## Summary

### Golden Rule:

> **When implementing Figma designs, the icon name in the design is NOT a suggestion—it's a specification.**
>
> **ALWAYS verify. NEVER assume. NEVER use "close enough".**

---

## Quick Reference

**Figma MCP Icon Pattern**:
```html
<div data-name="Icon / [Category] / [IconName]">
```

**Asset Naming Pattern**:
```
[category]-[icon-name]
```

**Code Usage**:
```swift
FSIconContainer(customIcon: "[category]-[icon-name]", size: .s14)
```

**Fallback Strategy** (only if icon doesn't exist):
```swift
FSIconContainer(customIcon: "calendar", size: .s16)
// TODO: Replace with actual [IconName] icon - Design specifies "[IconName]"
```

---

**Last Incident**: 2026-01-13
- **Issue**: Used `"sport-soccer"` when Figma specified `"Icon / Sport / Bandy"`
- **Root Cause**: Assumed existing code was correct without verifying against Figma design
- **Fix**: Created this rule document to enforce verification workflow

---

**Zero Tolerance**: Always verify icon names. No exceptions.
