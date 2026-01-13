# FlashScore Design System Documentation

**Location**: `FlashscorePrototype/DesignSystem/Documentation/`

This directory contains all design system rules, guidelines, and documentation that developers must follow when building FlashScore components.

---

## 📚 Documentation Index

### 🚨 Critical Rules (Must Read)

#### [FIGMA_TO_CODE_RULES.md](./FIGMA_TO_CODE_RULES.md) 🎨 **FIGMA IMPLEMENTATION** ⭐ **START HERE**

**🔑 RULE 0: Node ID is PRIMARY KEY** - Prevents ALL duplicates!

**Critical Workflow**:
```swift
// 1. Get Figma MCP output
<div data-node-id="30169:101076" data-name="Badges/Match/Stream">

// 2. CHECK MAPPING TABLE for this node-id
//    IF FOUND → REUSE existing component!
//    IF NOT FOUND → Implement new component

// 3. Always add to file header:
//  Figma Node ID: 30169:101076 🔑 PRIMARY KEY
```

**What's Covered**:
- 🔑 **Node ID security system** - Definitive duplicate prevention
- 🚨 **MANDATORY: Document node-id in file header** - Every component file must include node-id
- 📝 **Component naming rules** - Literal Figma path → SwiftUI (FS + path)
- 🎨 **Icon verification** - Always check Assets, never use SF Symbols
- 🔗 **Component composition** - Recognize instances in complex designs
- ✅ **Complete workflow** - From Figma MCP to SwiftUI code

**Quick References**:
```swift
// ❌ WRONG - Not checking node-id first
// (might create duplicate!)

// ✅ CORRECT - Check node-id in mapping table first
// Node ID "30169:101076" → Already exists → REUSE!

// ❌ WRONG - Dropping parts of Figma path
Figma: "Badges/Match/Stream" → FSStreamBadge  ❌

// ✅ CORRECT - Use EXACT Figma path
Figma: "Badges/Match/Stream" → FSBadgesMatchStream  ✅
```

---

#### [ICON_ASSET_RULES.md](./ICON_ASSET_RULES.md) ⭐ **START HERE**
**Rule**: Never use SF Symbols - Always use icons from Assets.xcassets/Icons/

- Complete inventory of available icons
- Icon naming conventions (lowercase-with-hyphens)
- Contextual icon selection guide
- Fallback strategy: Use `"calendar"` as placeholder
- Validation workflow and examples

**Quick Reference**:
```swift
// ❌ WRONG - SF Symbols forbidden
Image(systemName: "star.fill")
Image(systemName: "calendar")

// ✅ CORRECT - Use asset icons
FSIconContainer(customIcon: "icon-favorite", size: .s16)

// ✅ FALLBACK - If icon missing
FSIconContainer(customIcon: "calendar", size: .s16)  // TODO: Replace with [IconName]
```

#### [ICON_USAGE_RULES.md](./ICON_USAGE_RULES.md)
**Rule**: General icon usage guidelines

- Why SF Symbols are forbidden
- FSIconContainer usage patterns
- Icon sizing standards
- Common mistakes and corrections

---

#### [ASSET_NAMING_RULES.md](./ASSET_NAMING_RULES.md)
**Rule**: Always verify asset names exist before using them

- Complete inventory of 120+ team logos
- Exact naming conventions
- Asset validation workflow
- Fallback strategy when assets don't exist

**Quick Reference**:
```swift
// ❌ WRONG - guessing names
FSIconContainer(customIcon: "Real Madrid", size: .s16)  // Has space!

// ✅ CORRECT - verified in Assets
FSIconContainer(customIcon: "RealMadrid", size: .s16)   // Exact match
```

---

#### [FSAssetContainer-RULES.md](./FSAssetContainer-RULES.md)
**Rule**: Always wrap player photos, team logos, and tournament badges in FSAssetContainer

- Player photo variants and sizing
- Team logo display rules
- Tournament badge standards
- Placeholder fallback strategy

**Quick Reference**:
```swift
// Player photos
FSAssetContainer(
    .playerPhoto(assetName: "player-mbappe", size: .medium)
)

// Team logos
FSAssetContainer(
    .teamLogo(assetName: "RealMadrid", size: .small)
)
```

---

### 🧭 Navigation Guidelines

#### [SystemNavigation_FINAL.md](./SystemNavigation_FINAL.md)
Navigation architecture and patterns

#### [SystemNavigation_Migration.md](./SystemNavigation_Migration.md)
Migration guide for navigation updates

---

## 📖 How to Use This Documentation

### For Developers:

1. **Before starting any component work**:
   - Read `ICON_USAGE_RULES.md`
   - Read `ASSET_NAMING_RULES.md`
   - Check `../Components/_INDEX.md` for existing components

2. **When adding icons**:
   - Follow `ICON_USAGE_RULES.md`
   - Always use `FSIconContainer`
   - Never use SF Symbols

3. **When adding team logos/assets**:
   - Follow `ASSET_NAMING_RULES.md`
   - Check `Assets.xcassets/TeamLogos/` directory
   - Use exact asset names (case-sensitive)
   - Use "RealMadrid" as fallback if asset doesn't exist

4. **When implementing navigation**:
   - Refer to `SystemNavigation_FINAL.md`

---

## 🔍 Quick Validation Commands

### Check Available Team Logos:
```bash
ls Assets.xcassets/TeamLogos/*.imageset | sed 's|.*/||' | sed 's/.imageset//'
```

### Search for Specific Team:
```bash
ls Assets.xcassets/TeamLogos/ | grep -i "madrid"
```

### Find Icon Assets:
```bash
ls Assets.xcassets/Icons/ | grep -i "soccer"
```

---

## 📝 Documentation Maintenance

### When to Update:

- **ICON_USAGE_RULES.md**: When icon standards change or new icon types are added
- **ASSET_NAMING_RULES.md**: When new team logos or assets are added to Assets.xcassets
- **Navigation docs**: When navigation patterns or architecture changes

### Update Checklist:

- [ ] Update relevant .md file
- [ ] Update examples if needed
- [ ] Update `../Components/_INDEX.md` if rules changed
- [ ] Notify team of documentation changes

---

## ⚠️ Rule Enforcement

These rules are **CRITICAL** and must be followed:

1. **Never use SF Symbols** → Use FSIconContainer
2. **Always verify asset names** → Check Assets.xcassets first
3. **Use exact asset names** → Case-sensitive, no spaces
4. **Use fallback when needed** → "RealMadrid" + TODO comment

**Non-compliance causes**:
- Runtime errors
- Missing images in app
- Inconsistent icon sizing
- Design system violations

---

## 🔗 Related Files

- **Component Index**: `../Components/_INDEX.md`
- **Design Tokens**: `../Tokens/`
- **Component Catalog**: `../Components/ComponentCatalog/`

---

**Last Updated**: 2026-01-13
**Maintained By**: Design System Team
