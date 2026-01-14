# Figma to Code Implementation Rules

**Last Updated**: 2026-01-13

## 🚨 CRITICAL RULES

### Rule 0: 🔑 Node ID is PRIMARY KEY - Prevents ALL Duplicates

**Context**: Figma node-id is the ONLY definitive way to identify components. Always check node-id FIRST before implementing any component.

**Why Node ID**:
- ✅ **Immutable** - Never changes even if component renamed in Figma
- ✅ **Unique** - Each component has exactly one node-id
- ✅ **Definitive** - No interpretation, no ambiguity
- ✅ **Enables Composition** - Recognize component instances in complex designs

**Critical Workflow**:
```
1. Get Figma MCP output
2. Extract data-node-id="30169:101076"
3. CHECK MAPPING TABLE for this node-id
   ✅ IF FOUND → STOP! Reuse existing component
   ❌ IF NOT FOUND → Continue to implement
4. Never skip this check!
```

**Example**:
```javascript
// Figma MCP shows:
<div data-node-id="30169:101076" data-name="Badges/Match/Stream">

// Check mapping table:
// Node ID "30169:101076" → Already exists as FSStreamBadge
// → REUSE instead of creating duplicate!
```

**Why Names Alone Are NOT Enough**:
```
❌ Problem: Figma component renamed "Badges/Match/Stream" → "Streaming/Match"
   Name-based check: Fails - would create duplicate!

✅ Solution: Node ID stays "30169:101076"
   Node-based check: Succeeds - recognizes same component!
```

**🚨 MANDATORY: Always Document Node ID in File Header**:

**Every component file MUST include the node-id in its header comments** above the struct/class definition:

```swift
//
//  FSComponentName.swift
//  FlashscorePrototype
//
//  Component: [Description]
//  Category: [Widget/Composed/Primitive]
//  Figma Node ID: 30169:101076 🔑 PRIMARY KEY
//  Figma Component: "Badges/Match/Stream"
//  SwiftUI Name: FSComponentName ✅ (Correct naming)
//

import SwiftUI

/// Component description
struct FSComponentName: View {
    // Implementation
}
```

**Why This is Critical**:
- ✅ Enables quick lookup - developers can instantly find the Figma source
- ✅ Prevents duplicates - team can search codebase by node-id
- ✅ Maintains traceability - always know which Figma component this implements
- ✅ Supports refactoring - when Figma changes, find affected code instantly
- ✅ Code review efficiency - reviewers can verify against Figma design

**Enforcement**:
- ❌ **DO NOT merge** code without node-id in file header
- ❌ **DO NOT implement** Figma components without documenting node-id
- ✅ **ALWAYS add** node-id when creating new component from Figma
- ✅ **ALWAYS update** node-id in mapping table AND file header

---

### Rule 1: Always Check AVAILABLE_ICONS.md Before Using Any Icon

**See**:
- [AVAILABLE_ICONS.md](./AVAILABLE_ICONS.md) - **SEARCH THIS FIRST** for all available icons
- [ICON_ASSET_RULES.md](./ICON_ASSET_RULES.md) - Complete icon guidelines

**Critical Workflow**:
```
1. BEFORE implementing with icons:
   → Open AVAILABLE_ICONS.md
   → Use Cmd+F to search for keywords (e.g., "whistle", "stadium", "card")
   → If found: Use the EXACT name from the list
   → If NOT found: Use placeholder icon + TODO comment

2. IF found matching icon:
   → Use the EXACT asset name from Assets
   ✅ Example: Found "incidents-whistle" → Use "incidents-whistle"

3. IF icon doesn't exist:
   → Use placeholder icon with TODO comment
   → Document missing icon in file header
   ❌ NEVER make up non-existent icon names like "icon-whistle"
```

**Why This Matters**:
- ❌ **Making up names**: `"icon-whistle"` → Icon doesn't display, appears broken
- ✅ **Searching first**: Found `"incidents-whistle"` → Icon displays correctly
- 🎯 **Pattern recognition**: Look for similar prefixes (incidents-, action-, icon-)

**Search Commands**:
```bash
# Search for whistle icon
grep -r "whistle" /path/to/Assets.xcassets/Icons/

# List all incidents icons
find Assets.xcassets/Icons -name "incidents-*.imageset"

# Search by keyword in codebase
grep -r "incidents-" --include="*.swift" .
```

**Example - Match Information Widget**:
```swift
❌ WRONG (made up name):
customIcon: "icon-whistle"  // Doesn't exist!

✅ CORRECT (searched and found):
customIcon: "incidents-whistle"  // Found in Assets.xcassets/Icons/

🔄 PLACEHOLDER (doesn't exist yet):
customIcon: "action-calendar"  // TODO: Replace with actual stadium icon when available
```

**Quick Rule**: Icon names in Figma MCP output MUST match Assets exactly - never guess or use "similar" icons. ALWAYS search Assets first.

### Rule 2: Follow Figma Naming + Track FS Prefix Mapping

**Context**: Figma component names must be preserved in SwiftUI implementation (with "FS" prefix). Track the mapping to recognize components in future designs.

**Pattern** (Literal 1:1 Mapping):
```
Figma: "Badges/Match/Stream"
SwiftUI: "FSBadgesMatchStream"

Steps:
1. Take Figma path: "Badges/Match/Stream"
2. Remove slashes: "BadgesMatchStream"
3. Add FS prefix: "FSBadgesMatchStream"

Simple rule: FS + (Figma path with slashes converted to PascalCase)
```

**Why This Matters**:
- Literal 1:1 mapping - no interpretation needed
- When you see "Badges/Match/Stream" in Figma, you immediately know it's `FSBadgesMatchStream`
- Prevents duplicate implementations
- Easy to trace between Figma and code
- No ambiguity about what to keep or drop

**Component Name Mapping Table** (Maintain this):

**🔑 PRIMARY KEY: Node ID** - Always check node-id FIRST to prevent duplicates!

| Node ID | Figma Component Name | SwiftUI Implementation | File Location | Status |
|---------|---------------------|------------------------|---------------|--------|
| `54159:17697` | `Match/Prediction` | `FSMatchPrediction` ✅ | `Widgets/FSMatchPrediction.swift` | Correct |
| `54148:14607` | `Rows/MatchInsights` | `FSMatchInsight` ❌ | `Widgets/FSMatchInsight.swift` | **WRONG**: Should be `FSRowsMatchInsights` |
| `36205:72058` | `Odds/Widget` | `FSOddsWidget` ✅ | `Widgets/FSOddsWidget.swift` | Correct |
| `30169:103982` | `Match/Streaming/Widget` | `FSStreamingWidget` ✅ | `Widgets/FSStreamingWidget.swift` | Implemented |
| `14762:154668` | `Match/InformationRow/Widget` | `FSMatchInformationRowWidget` ✅ | `Widgets/FSMatchInformationRowWidget.swift` | Implemented |
| `30169:101076` | `Badges/Match/Stream` | `FSStreamBadge` ❌ | `Primitives/FSStreamBadge.swift` | **WRONG**: Should be `FSBadgesMatchStream` |
| `13:3406` | `Tabs/Secondary` | `FSSecondaryTabs` ✅ | *(to be implemented)* | To be implemented |
| `190:11819` | `Tabs/Primary` | `FSPrimaryTabs` ✅ | *(to be implemented)* | To be implemented |
| `4188:111096` | `Headers/Competition` | `FSCompetitionHeader` ✅ | *(to be implemented)* | To be implemented |
| `25348:323019` | `Rows/Competition` | `FSCompetitionRow` ✅ | *(to be implemented)* | To be implemented |
| `13:3050` | `Calendar` | `FSCalendar` ✅ | *(to be implemented)* | To be implemented |
| `6249:87013` | `Widgets/MatchScoreBox` | `FSMatchScoreBox` ✅ | *(to be implemented)* | To be implemented |
| `435:23036` | `Headers/List/Section` | `FSHeadersListSection` ✅ | `Composed/FSHeadersListSection.swift` | Implemented |
| `435:22757` | `Headers/List/Main` | `HeadersListMain` ✅ | `Composed/HeadersListMain.swift` | Implemented |
| `32994:27684` | `Buttons/Bookmaker` | `FSBookmakerButton` ✅ | `Primitives/FSBookmakerButton.swift` | Implemented |
| `36205:18396` | `Logos/Bookmaker` | `FSBookmakerLogo` ✅ | `Primitives/FSBookmakerLogo.swift` | Implemented |
| `45:7020` | `Buttons/Favorite` | `FSFavoriteButton` ✅ | `Primitives/FSFavoriteButton.swift` | Implemented |
| `13:4367` | `Badges/Form` | `FSFormBadge` ✅ | `Primitives/FSFormBadge.swift` | Implemented |
| `14178:659` | `Badges/Live` | `FSLiveBadge` ✅ | `Primitives/FSLiveBadge.swift` | Implemented |
| `36205:18297` | `Indicators/Odds` | `FSOddsIndicator` ✅ | `Primitives/FSOddsIndicator.swift` | Implemented |
| `12476:127246` | `Badges/Rating` | `FSRatingBadge` ✅ | `Primitives/FSRatingBadge.swift` | Implemented |
| `13:2895` | `Tabs/Secondary/Item` | `FSSecondaryTabItem` ✅ | `Primitives/FSSecondaryTabItem.swift` | Implemented |
| `13:2887` | `Tabs/Primary/Item` | `FSTabItem` ✅ | `Primitives/FSTabItem.swift` | Implemented |
| `3512:85364` | `Buttons/Primary/Large` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| `28423:62479` | `Buttons/Primary/Medium` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| `28423:62895` | `Buttons/Primary/Small` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| `28438:294491` | `Buttons/BrandRed/Large` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| `28438:293564` | `Buttons/BrandRed/Medium` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| `3516:86979` | `Buttons/BrandRed/Small` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| `28438:295352` | `Buttons/Secondary/Large` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| `28442:296561` | `Buttons/Secondary/Medium` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| `28442:297307` | `Buttons/Secondary/Small` | `FSButton` ✅ | `Primitives/FSButton.swift` | Implemented (unified component) |
| *(no tracking)* | *(wrapper)* | `FSIconContainer` ✅ | `Primitives/FSIconContainer.swift` | Generic wrapper - no node-id |
| *(no tracking)* | *(wrapper)* | `FSAssetContainer` ✅ | `Primitives/FSAssetContainer.swift` | Generic wrapper - no node-id |
| `46395:136458` | `Atoms/Headers/Section/Right Content` | `FSSectionHeaderTrailing` ✅ | `Primitives/FSSectionHeaderTrailing.swift` | Implemented (3 variants: Icon, Label, Disclosure) |
| *(to be removed)* | *(deprecated)* | `FSBadge` ❌ | `Primitives/FSBadge.swift` | **DELETE** |
| *(to be removed)* | *(deprecated)* | `FSButton` ❌ | `Primitives/FSButton.swift` | **DELETE** |
| *(to be removed)* | *(deprecated)* | `FSIcon` ❌ | `Primitives/FSIcon.swift` | **DELETE** |

**Naming Convention**:
- **Figma**: `Category/Subcategory/ComponentName` (with slashes)
- **SwiftUI**: `FS + FigmaPath` (convert slashes to PascalCase)
- **Rule**: Take Figma path EXACTLY as is, add "FS" prefix, convert to PascalCase
- **No dropping, no reordering, no abbreviating**

**Mapping Rules**:

1. **Take Figma path exactly as it is**:
   - Convert slashes to PascalCase
   - Add "FS" prefix
   - Do NOT drop any parts
   - Do NOT reorder any parts
   - Do NOT abbreviate

2. **Examples**:
```
Figma: "Match/Prediction"           → FSMatchPrediction
Figma: "Rows/MatchInsights"         → FSRowsMatchInsights
Figma: "Odds/Widget"                → FSOddsWidget
Figma: "Badges/Match/Stream"        → FSBadgesMatchStream
Figma: "Headers/List/Section"       → FSHeadersListSection
Figma: "Badges/Live"                → FSBadgesLive
Figma: "Icon Container"             → FSIconContainer
```

**❌ Common Mistakes**:
```
Figma: "Badges/Match/Stream"
WRONG: FSStreamBadge            (drops parts!)
WRONG: FSMatchStreamBadge       (drops "Badges"!)
RIGHT: FSBadgesMatchStream      (exact Figma path)

Figma: "Rows/MatchInsights"
WRONG: FSMatchInsight           (drops "Rows"!)
RIGHT: FSRowsMatchInsights      (exact Figma path)

Figma: "Match/Odds/Bookmaker"
WRONG: FSBookmaker              (drops context!)
RIGHT: FSMatchOddsBookmaker     (exact Figma path)
```

**Why This Matters**:
- Literal 1:1 mapping between Figma and code
- No guessing what to drop or keep
- Prevents naming collisions
- Easy to trace back to Figma design
- Makes component purpose immediately clear from name

---

## 🔑 Using Node ID for Component Composition

### Recognizing Component Instances in Complex Designs

When you receive a complex design that uses existing component instances, the node-id tells you what to reuse:

**Example Scenario**:
```javascript
// Figma MCP output for a Match Detail screen:
<div data-name="Match/Detail/Screen">

  // Header instance
  <div data-node-id="12345:67890" data-name="Headers/Sport">
    ...
  </div>

  // Prediction widget instance
  <div data-node-id="54159:17697" data-name="Match/Prediction">
    ...
  </div>

  // Stream badge instances
  <div data-node-id="30169:101076" data-name="Badges/Match/Stream">
    Title
  </div>
  <div data-node-id="30169:101076" data-name="Badges/Match/Stream">
    ESPN+
  </div>

</div>
```

**How to Process This**:

1. **Check each node-id** against mapping table:
   ```
   12345:67890 → Check... not found, new component "FSHeadersSport"
   54159:17697 → Check... FOUND! FSMatchPrediction already exists
   30169:101076 → Check... FOUND! FSStreamBadge already exists
   ```

2. **Compose using existing components**:
   ```swift
   struct FSMatchDetailScreen: View {
       var body: some View {
           VStack {
               // New component - implement it
               FSHeadersSport(...)

               // Existing - reuse!
               FSMatchPrediction(...)

               // Existing - reuse multiple instances!
               FSStreamBadge(title: "Title", ...)
               FSStreamBadge(title: "ESPN+", ...)
           }
       }
   }
   ```

3. **Result**: Only implement what's NEW, compose with what exists

**Same Node ID = Same Component Instance**:
- If you see `data-node-id="30169:101076"` multiple times → Same component, different data
- Don't recreate, just call with different parameters

---

## Icon Verification Quick Guide

**📖 See [ICON_ASSET_RULES.md](./ICON_ASSET_RULES.md) for complete icon documentation**

### Quick Workflow:

1. **Read Figma MCP output**: Extract icon name from `data-name="Icon / Sport / Bandy"`
2. **Map to asset name**: `"Icon / Sport / Bandy"` → `"sport-bandy"`
3. **Verify in Assets**: Check Assets.xcassets/Icons/ for exact match
4. **Use exact name**: `FSIconContainer(customIcon: "sport-bandy", size: .s14)`

### Common Mapping Pattern:
```
Figma: "Icon / [Category] / [Name]" → Asset: "[category]-[name]"
```

### ❌ Never:
- Guess icon names
- Use "similar" icons
- Use SF Symbols

### ✅ Always:
- Verify exact asset name
- Use FSIconContainer
- Check ICON_ASSET_RULES.md if unsure

---

## Implementation Workflow

```
1. GET FIGMA DESIGN
   ↓
2. CALL mcp__figma-desktop__get_design_context
   ↓
3. READ THE OUTPUT CAREFULLY
   - 🔑 PRIMARY: Extract data-node-id (e.g., "30169:101076")
   - Extract data-name (Figma component name)
   - Note all icon component names
   - Note all text content
   - Note all colors and spacing
   ↓
4. 🔑 CHECK NODE ID IN MAPPING TABLE (PREVENTS DUPLICATES!)
   - Search mapping table for this node-id
   - If FOUND → Component already implemented!
     → STOP! Reuse existing component (e.g., FSBadgesMatchStream)
   - If NOT FOUND → New component, continue to step 5
   ↓
5. VERIFY ICONS (See ICON_ASSET_RULES.md)
   - Extract icon names from data-name attributes
   - Map Figma names → Asset names
   - Verify assets exist in Assets.xcassets/Icons/
   ↓
6. IMPLEMENT CODE
   - Create component with "FS" prefix
   - Follow Figma naming structure (FS + FigmaPath)
   - 🚨 MANDATORY: Add node-id to file header comments (see Rule 0)
   - Use standardized header format:
     //  Figma Node ID: XXXXX:XXXXX 🔑 PRIMARY KEY
     //  Figma Component: "Component/Path"
     //  SwiftUI Name: FSComponentName ✅
   ↓
7. UPDATE MAPPING TABLE
   - 🔑 Add node-id (PRIMARY KEY)
   - Add Figma component name
   - Add SwiftUI implementation name
   - Add file location
   - Update FIGMA_TO_CODE_RULES.md mapping table
   ↓
8. VERIFY IMPLEMENTATION
   - Double-check icon names match Figma
   - Cross-reference with screenshot
   - Test in preview
   - Verify node-id is documented in file header
   - Verify node-id is in mapping table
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

---

## 📋 Quick Reference: Node ID Workflow

### Before Implementing ANY Component:

```
Step 1: Get Figma MCP output
        ↓
Step 2: Extract data-node-id="XXXXX:XXXXX"
        ↓
Step 3: Search mapping table for this node-id
        ↓
        IF FOUND:
          ✅ Component exists!
          → Check SwiftUI name in table
          → REUSE that component
          → DO NOT implement new one
          → STOP HERE
        ↓
        IF NOT FOUND:
          ✅ New component!
          → Continue to implementation
          → Add node-id to file header
          → Add node-id to mapping table
```

### File Header Template:

```swift
//
//  FS[ComponentName].swift
//  FlashscorePrototype
//
//  Figma Node ID: 30169:101076 🔑 PRIMARY KEY
//  Figma Component: "Badges/Match/Stream"
//  SwiftUI Name: FSBadgesMatchStream
//
```

### Mapping Table Entry Template:

```markdown
| `30169:101076` | `Badges/Match/Stream` | `FSBadgesMatchStream` | `Primitives/FSBadgesMatchStream.swift` | Status |
```

### Key Points:

- 🔑 **Node ID is PRIMARY KEY** - Check it FIRST
- ✅ **Same node-id** = Same component = REUSE
- ❌ **Never skip** node-id check
- 📝 **Always document** node-id in file header and mapping table
- 🎯 **Enables composition** - Spot component instances in complex designs

---

**Last Updated**: 2026-01-13
**Maintained By**: Design System Team
