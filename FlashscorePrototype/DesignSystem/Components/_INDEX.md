# FlashScore Component Catalog

**Last Updated**: 2026-01-14

This is the master catalog of all available components in the FlashScore design system. **Always check this file before creating new components.**

---

## 🚨 CRITICAL RULES

### 0. FIGMA TO CODE - VERIFY ICON NAMES

**When implementing Figma designs via MCP, icon names MUST match exactly what's in the design.**

📖 **Full documentation**: `DesignSystem/Documentation/FIGMA_TO_CODE_RULES.md`

**Quick Rule**:
```swift
// Figma MCP output shows: data-name="Icon / Sport / Bandy"
// ❌ WRONG - Using "similar" icon
.sportIcon("sport-soccer")  // NO! Figma said Bandy, not Soccer!

// ✅ CORRECT - Exact match from Figma
.sportIcon("sport-bandy")   // Verified in Assets

// Workflow:
// 1. Read Figma MCP component name: "Icon / Sport / Bandy"
// 2. Map to asset: "sport-bandy"
// 3. Verify asset exists in Assets.xcassets/Icons/
// 4. Use exact name in code
```

---

### 1. NO SF SYMBOLS - USE ASSET ICONS ONLY

**NEVER use SF Symbols in FlashScore. ALWAYS use icons from Assets.xcassets/Icons/**

📖 **Full documentation**:
- `DesignSystem/Documentation/ICON_ASSET_RULES.md` ← **Read this first!**
- `DesignSystem/Documentation/ICON_USAGE_RULES.md` (General guidelines)

**Quick Rule**:
```swift
// ❌ WRONG - SF Symbols forbidden
Image(systemName: "star.fill")
Image(systemName: "calendar")
FSIconContainer(sfSymbol: "star.fill", size: .s16)

// ✅ CORRECT - Use asset icons
FSIconContainer(customIcon: "icon-favorite", size: .s16)   // Verified in Assets
FSIconContainer(customIcon: "calendar", size: .s16)        // Verified in Assets

// ✅ FALLBACK - If icon doesn't exist
FSIconContainer(customIcon: "calendar", size: .s16)        // Use as placeholder
// TODO: Replace with actual [IconName] icon
```

### 2. ASSET NAME VALIDATION

**ALWAYS verify asset names exist in Assets.xcassets before using them in code.**

📖 **Full documentation**: See `DesignSystem/Documentation/ASSET_NAMING_RULES.md`

**Quick Rule**:
```swift
// ❌ WRONG - guessing names
FSIconContainer(customIcon: "Real Madrid", size: .s16)  // Has space!

// ✅ CORRECT - verified in Assets
FSIconContainer(customIcon: "RealMadrid", size: .s16)   // Exact match

// ✅ FALLBACK - if team not in assets
FSIconContainer(customIcon: "RealMadrid", size: .s16)   // Use as placeholder
// TODO: Replace with actual [TeamName] logo
```

**Available team logos**: Check `Assets.xcassets/TeamLogos/` or see `DesignSystem/Documentation/ASSET_NAMING_RULES.md` for full list.

---

## Design Tokens (Layer 1)

Foundation elements that all components use. **DO NOT modify without DesignOps approval.**

### FSColor
**Location**: `DesignSystem/Tokens/FSColor.swift`

**Brand Colors**:
- `.brandRed500` - Primary brand color (#FF0046)
- `.brandSlateBlack500` - Secondary brand color (#001E28)

**Semantic Colors**:
- `.fsLive` - Live match indicator
- `.fsFinished` - Finished match status
- `.fsScheduled` - Scheduled match
- `.fsBackground` / `.fsBackgroundSecondary`
- `.fsTextPrimary` / `.fsTextSecondary` / `.fsTextInverse`
- `.fsBorder` / `.fsBorderActive`

**Utility**:
- `Color(hex: String)` - Initialize from hex string

---

### FSTypography
**Location**: `DesignSystem/Tokens/FSTypography.swift`

**Headlines**:
- `.headlineXL` (28pt, bold)
- `.headlineLarge` (24pt, bold)
- `.headlineMedium` (20pt, bold)
- `.headlineSmall` (18pt, semibold)

**Body**:
- `.bodyLarge` (16pt)
- `.bodyMedium` (14pt)
- `.bodySmall` (13pt)

**Captions**:
- `.captionLarge` (12pt, medium)
- `.captionMedium` (11pt, medium)
- `.captionSmall` (10pt)

**Specialized**:
- `.scoreDisplay` (32pt, bold) - Large scores
- `.matchTime` (14pt, semibold) - Live times
- `.teamName` (15pt, medium) - Team names
- `.buttonLabel` (15pt, semibold) - Buttons
- `.badgeLabel` (11pt, bold) - Badges

---

### FSSpacing
**Location**: `DesignSystem/Tokens/FSSpacing.swift`

**Base Scale** (8pt grid):
- `.xxs` = 4pt
- `.xs` = 8pt
- `.sm` = 12pt
- `.md` = 16pt
- `.lg` = 24pt
- `.xl` = 32pt
- `.xxl` = 40pt

**Component-Specific**:
- `.cardPadding` = 16pt
- `.matchRowGap` = 8pt
- `.screenMargin` = 16pt
- `.sectionGap` = 24pt
- `.buttonPaddingVertical` = 12pt
- `.buttonPaddingHorizontal` = 16pt
- `.badgePadding` = 4pt

---

## Primitive Components (Layer 2)

Basic building blocks. Compose these to build features.

### FSIcon
**Location**: `DesignSystem/Components/Primitives/FSIcon.swift`

**Purpose**: Wrapper for custom FlashScore icons from Assets

**Usage**:
```swift
FSIcon(name: "icon-matches", size: .medium)
FSIcon(name: "icon-live", size: .small, color: .fsLive)
```

**Sizes**:
- `.small` (16pt)
- `.medium` (24pt)
- `.large` (32pt)
- `.custom(CGFloat)`

**Props**:
- `name: String` - Icon name from Assets.xcassets/Icons/
- `size: IconSize` - Icon size
- `color: Color?` - Optional tint color

**When to Use**:
- Tab bar icons
- Action buttons
- Visual indicators
- Custom branded icons

**When NOT to Use**:
- Use SF Symbols for system icons (rare in FlashScore)

---

### FSButton
**Location**: `DesignSystem/Components/Primitives/FSButton.swift`

**Purpose**: Branded button with multiple styles

**Usage**:
```swift
FSButton(title: "View Stats", style: .primary) { }
FSButton(title: "Cancel", style: .secondary) { }
FSButton(title: "Learn More", style: .ghost) { }
```

**Styles**:
- `.primary` - Red background, white text
- `.secondary` - White background, red border
- `.ghost` - Transparent, text only

**Props**:
- `title: String` - Button label
- `style: ButtonStyle` - Visual variant
- `action: () -> Void` - Tap handler

**When to Use**:
- Primary actions (subscribe, follow)
- Secondary actions (view details)
- Inline text links (ghost variant)

**When NOT to Use**:
- Navigation (use NavigationLink)
- Simple icons (use FSIcon with tap gesture)

---

### FSStreamBadge
**Location**: `DesignSystem/Components/Primitives/FSStreamBadge.swift`

**Purpose**: Streaming badge for displaying streaming providers with multiple variants

**Usage**:
```swift
// Link badge with logo
FSStreamBadge(
    type: .link,
    title: "bet365",
    logo: "bookmaker-logo",
    action: { /* open stream */ }
)

// Link badge without logo
FSStreamBadge.linkNoLogo(
    title: "ESPN+",
    action: { /* open stream */ }
)

// Base text only
FSStreamBadge.base(title: "Information")

// More badge with chevron
FSStreamBadge.more(
    title: "Show more",
    action: { /* expand */ }
)
```

**Types**:
- `.link` - With optional logo and external link icon (8x8)
- `.base` - Text only, no background or border
- `.more` - With chevron right icon (8x8)

**Props**:
- `type: BadgeType` - Badge variant
- `title: String` - Badge text
- `logo: String?` - Optional logo asset name (12x12)
- `action: (() -> Void)?` - Optional tap handler

**Features**:
- 24pt fixed height
- External link icon for .link type
- Chevron right for .more type
- Optional bookmaker/provider logo
- Border and background for .link and .more
- Plain text for .base

**When to Use**:
- Streaming provider badges in match details
- External link buttons to streaming services
- "Show more" expand buttons for streaming lists

**When NOT to Use**:
- General buttons (use FSButton)
- Match status indicators (use FSBadge)
- Navigation items

---

### FSBadge
**Location**: `DesignSystem/Components/Primitives/FSBadge.swift`

**Purpose**: Status indicator for match states

**Usage**:
```swift
FSBadge(text: "LIVE", variant: .live)
FSBadge(text: "FT", variant: .finished)
FSBadge(text: "18:00", variant: .scheduled)
```

**Variants**:
- `.live` - Red background for live matches
- `.finished` - Gray background for finished
- `.scheduled` - Slate background for upcoming
- `.custom(backgroundColor: Color, textColor: Color)`

**Props**:
- `text: String` - Badge text (auto-uppercased)
- `variant: BadgeVariant` - Color style

**When to Use**:
- Match status (LIVE, FT, HT)
- Time indicators (18:00, 45'+2)
- Small labels and tags

**When NOT to Use**:
- Buttons (use FSButton)
- Large status messages (use Text with styling)

---

### FSBadgesNewsMeta
**Location**: `DesignSystem/Components/Primitives/FSBadgesNewsMeta.swift`
**Figma Node ID**: 9:239

**Purpose**: News meta badge for marking updated or sponsored content

**Usage**:
```swift
// Updated badge
FSBadgesNewsMeta.updated()

// Sponsored content badge (default)
FSBadgesNewsMeta.content()

// Custom content badge
FSBadgesNewsMeta.content("Partner content")
```

**Types**:
- `.updated` - Pink background (#ffe6f3), red text (#ff0046), displays "Updated"
- `.content(text: String)` - Gray background (#eee), dark text (#001e28), custom text

**Props**:
- `type: BadgeType` - Badge variant

**Features**:
- 4px border radius
- 4px horizontal padding
- 2px vertical padding (content) or 0px (updated)
- 12pt Regular font

**When to Use**:
- News articles marked as updated
- Sponsored/promoted content indicators
- Partner content labels
- Ad labels

**When NOT to Use**:
- Match status (use FSBadge)
- Interactive buttons (use FSButton)
- Streaming providers (use FSStreamBadge)

---

## Widget Components (Layer 3)

### FSMatchPrediction
**Location**: `DesignSystem/Components/Widgets/FSMatchPrediction.swift`

**Purpose**: Match prediction widget with AI-powered predicted goals and insights

**Usage**:
```swift
FSMatchPrediction(
    predictedGoals: .init(
        homeValue: 1.5,
        awayValue: 0.4,
        homeTeamLogo: "RealMadrid",
        awayTeamLogo: "Osasuna"
    ),
    insights: FSMatchInsight(
        rows: [
            .init(
                leadingIcon: .sportIcon("sport-soccer"),
                text: .init([
                    .init("Most likely outcomes 1:0 or 2:1", bold: true),
                    .init(" for Madrid.")
                ])
            )
        ],
        expandButton: .init(text: "Show more insights") {
            // Expand action
        }
    )
)
```

**Props**:
- `predictedGoals: PredictedGoals` - Home/away predicted goal values with team logos
- `insights: FSMatchInsight` - Match insights component
- `showInfoIcon: Bool` - Show info icon in header (default: true)
- `showAdvertisement: Bool` - Show advertisement label (default: true)

**PredictedGoals**:
- `homeValue: Double` - Predicted goals for home team
- `awayValue: Double` - Predicted goals for away team
- `homeTeamLogo: String` - Home team logo asset name
- `awayTeamLogo: String` - Away team logo asset name

**Features**:
- AI prediction icon in header
- Horizontal bar chart visualization
- Automatic percentage calculation
- Integrated match insights

**When to Use**:
- Scheduled match detail pages
- Pre-match prediction displays
- First widget below primary tabs
- AI-powered match analysis

**When NOT to Use**:
- Live matches (use live stats instead)
- Finished matches (use match summary)
- Matches without prediction data

---

### FSMatchInsight
**Location**: `DesignSystem/Components/Widgets/FSMatchInsight.swift`

**Purpose**: AI-assisted match insights card displaying predictions and analysis

**Usage**:
```swift
// Simple single insight
FSMatchInsight.simple(
    text: "Mbappe scored 5 goals in last 4 games.",
    leadingIcon: .sportIcon("icon-high-performance")
)

// Multiple insights with AI badge
FSMatchInsight(
    rows: [
        .init(
            leadingIcon: .sportIcon("icon-soccer"),
            text: .init([
                .init("Most likely outcomes 1:0 or 2:1", bold: true),
                .init(" for Madrid.")
            ])
        ),
        .init(
            leadingIcon: .teamLogo("real-madrid-logo"),
            text: .init([
                .init("Madrid ", bold: true),
                .init("missing Bellingham (0.5 goals / match).")
            ])
        )
    ],
    showAIBadge: true,
    expandButton: .init(text: "Show more insights") {
        // Expand action
    }
)
```

**Props**:
- `rows: [InsightRow]` - Array of insight rows
- `showAIBadge: Bool` - Show AI icon badge (default: false)
- `expandButton: ExpandButton?` - Optional expand/collapse button

**InsightRow**:
- `leadingIcon: LeadingIcon?` - Optional icon (team logo, sport icon, custom)
- `text: AttributedText` - Text with bold and regular segments

**When to Use**:
- Match prediction displays
- AI-generated match analysis
- Statistical insights about teams/players
- Pre-match analysis cards

**When NOT to Use**:
- Live match updates (use different component)
- Simple text-only information (use Text with styling)
- User-generated content

---

## Composed Components (Layer 2)

### FSNewsArticleMedium
**Location**: `DesignSystem/Components/Composed/FSNewsArticleMedium.swift`
**Figma Node ID**: 10:377

**Purpose**: Medium-sized news article card with thumbnail, badges, and metadata

**Usage**:
```swift
// Full featured article card
FSNewsArticleMedium(
    thumbnail: "news-djokovic",
    topBadges: ["Sponsored content"],
    headline: "Djokovic overcomes slow start to ease past Popyrin",
    date: "13.08.2023",
    showUpdatedBadge: true,
    showBottomSeparator: true,
    onTap: { /* navigate to article */ }
)

// Minimal article card
FSNewsArticleMedium(
    headline: "Quick news update",
    onTap: { /* navigate */ }
)
```

**Props**:
- `thumbnail: String?` - Optional thumbnail image (120x80)
- `topBadges: [String]` - Badge texts for top of card
- `headline: String` - Article headline (max 3 lines)
- `date: String?` - Optional publication date
- `showUpdatedBadge: Bool` - Show "Updated" badge
- `showBottomSeparator: Bool` - Show bottom divider
- `onTap: (() -> Void)?` - Optional tap handler

**Features**:
- Optional thumbnail image (8px corner radius)
- Multiple top badges support
- 3-line headline with ellipsis
- Optional metadata row (date + updated badge)
- Optional bottom separator
- Tap handler for navigation

**Composition**:
- Uses FSBadgesNewsMeta for badges
- 16px horizontal padding
- 12px vertical padding
- 16px gap between thumbnail and content

**When to Use**:
- News feeds and article lists
- Breaking news sections
- Editorial content cards
- Sponsored content articles

**When NOT to Use**:
- Full article pages (use dedicated article view)
- Very short snippets (use smaller card variant)
- Non-news content (use appropriate card type)

---

Coming soon:
- `FSMatchCard` - Standard match display card
- `FSTeamRow` - Team name + logo + score
- `FSParticipantHeader` - Match participants header

---

## Component Decision Guide

### Before Creating New Components:

1. **Search this file** - Is there an existing component?
2. **Check if composition works** - Can you combine 2-3 primitives?
3. **Evaluate reusability** - Will this be used 3+ times?
4. **Consider complexity** - Does it have unique state/logic?

### Create New Component When:
- ✅ Existing components need heavy customization
- ✅ Pattern repeats 3+ times across features
- ✅ Has unique internal state or logic
- ✅ Composition becomes too complex

### Don't Create New Component When:
- ❌ Simple modifier achieves the goal
- ❌ One-off custom layout
- ❌ Can compose cleanly from 2-3 primitives

---

## Adding New Components

When you create a new component:

1. Place in appropriate directory (`Primitives/` or `Composed/`)
2. Use design tokens exclusively (no hardcoded values)
3. Add to this catalog with:
   - Location path
   - Purpose description
   - Usage examples
   - Props documentation
   - When to use / when NOT to use
4. Include `#Preview` in component file
5. Add visual reference if possible

---

## Icons Reference

**Available Icons** (in `Assets.xcassets/Icons/`):
- `icon-matches` - Matches tab icon
- `icon-live` - Live tab icon
- `icon-favorites` - Favorites tab icon
- `icon-standings` - Standings tab icon

*More icons to be added as needed*

---

## Usage Examples

### Example 1: Match Status Display
```swift
HStack {
    FSBadge(text: "LIVE", variant: .live)
    Text("45'+2")
        .font(FSTypography.matchTime)
        .foregroundColor(.fsTextSecondary)
}
```

### Example 2: Team Score Row
```swift
HStack {
    FSIcon(name: "team-arsenal", size: .small)
    Text("Arsenal")
        .font(FSTypography.teamName)
    Spacer()
    Text("2")
        .font(FSTypography.scoreDisplay)
}
.padding(FSSpacing.md)
```

### Example 3: Action Buttons
```swift
VStack(spacing: FSSpacing.sm) {
    FSButton(title: "Follow Team", style: .primary) {
        // Action
    }
    FSButton(title: "View Stats", style: .secondary) {
        // Action
    }
}
```

---

**Questions?** Check `DesignSystem/Documentation/` for design guidelines.
