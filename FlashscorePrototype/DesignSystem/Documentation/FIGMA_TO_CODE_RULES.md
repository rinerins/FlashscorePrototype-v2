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

### Rule 1: Always Verify Icon Names from Figma

**Context**: When implementing Figma designs via MCP, icon names MUST match exactly what's specified in the design, not what seems "similar" or "close enough".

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
| `30169:101076` | `Badges/Match/Stream` | `FSStreamBadge` ❌ | `Primitives/FSStreamBadge.swift` | **WRONG**: Should be `FSBadgesMatchStream` |
| `13:3406` | `Tabs/Secondary` | `FSSecondaryTabs` ✅ | *(to be implemented)* | To be implemented |
| `190:11819` | `Tabs/Primary` | `FSPrimaryTabs` ✅ | *(to be implemented)* | To be implemented |
| `4188:111096` | `Headers/Competition` | `FSCompetitionHeader` ✅ | *(to be implemented)* | To be implemented |
| `25348:323019` | `Rows/Competition` | `FSCompetitionRow` ✅ | *(to be implemented)* | To be implemented |
| `13:3050` | `Calendar` | `FSCalendar` ✅ | *(to be implemented)* | To be implemented |
| `6249:87013` | `Widgets/MatchScoreBox` | `FSMatchScoreBox` ✅ | *(to be implemented)* | To be implemented |
| `435:23036` | `Headers/List/Section` | `FSHeadersListSection` ✅ | *(to be implemented)* | To be implemented |
| `435:22757` | `Headers/List/Main` | `HeadersListMain` ✅ | *(to be implemented)* | To be implemented |
| *(unknown)* | `Icon Container` | `FSIconContainer` ✅ | `Primitives/FSIconContainer.swift` | Correct |
| *(unknown)* | `Badges/Live` | `FSBadge` ❌ | `Primitives/FSBadge.swift` | **WRONG**: Should be `FSBadgesLive` |
| *(to be removed)* | *(deleted)* | `FSCategoryTabs` ❌ | *(marked for deletion)* | **DELETE THIS** - Duplicate of FSSecondaryTabs |
| *(to be removed)* | *(deleted)* | `FSFavoriteTeamCard` ❌ | *(marked for deletion)* | **DELETE THIS** |
| *(to be removed)* | *(deleted)* | `FSSportHeader` ❌ | *(marked for deletion)* | **DELETE THIS** |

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
5. FOR EACH ICON:
   a. Extract icon name from data-name attribute
   b. Map Figma name → Asset name
   c. Verify asset exists in Assets.xcassets/Icons/
   d. Use EXACT asset name in code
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
