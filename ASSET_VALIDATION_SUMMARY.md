# Asset Name Validation Summary

**Date**: 2026-01-13
**Status**: ✅ All asset references validated

---

## Rule Implementation

### New Documentation Created:

1. **`DesignSystem/Components/ComponentCatalog/ASSET_NAMING_RULES.md`**
   - Comprehensive guide for asset naming
   - Full list of 120+ available team logos
   - Validation workflow and examples
   - Common mistakes and corrections

2. **`DesignSystem/Components/_INDEX.md`** (Updated)
   - Added CRITICAL RULE #2: Asset Name Validation
   - Quick reference guide
   - Links to full documentation

---

## Validation Results

### ✅ Current Code Status: COMPLIANT

All team logo references in the codebase use correct asset names:

| File | Line | Reference | Status |
|------|------|-----------|--------|
| `MatchDetailView.swift` | Multiple | `"RealMadrid"` | ✅ Correct |
| `MatchDetailView.swift` | Multiple | `"Osasuna"` | ✅ Correct |
| `FSMatchPrediction.swift` | Previews | `"RealMadrid"` | ✅ Correct |
| `FSMatchPrediction.swift` | Previews | `"Osasuna"` | ✅ Correct |
| `FSMatchInsight.swift` | Previews | `"RealMadrid"` | ✅ Correct |
| `FSMatchInsight.swift` | Previews | `"Osasuna"` | ✅ Correct |
| `FSMatchInsight.swift` | Previews | `"FortunaLigaSpartaPraha"` | ✅ Correct |

**No violations found!** 🎉

---

## Asset Inventory

### Team Logos Available: 120+

**Categories:**
- ⚽ Football/Soccer: 70+ teams
- 🏀 NBA Basketball: 9 teams
- 🏒 NHL Hockey: 17 teams
- ⚾ MLB Baseball: 6 teams
- 🏈 AFL Australian Football: 4 teams
- 🇨🇿 Czech Leagues: 25+ teams

### Most Used Teams (Quick Reference):

| Team | Asset Name | Alternative |
|------|------------|-------------|
| Real Madrid | `"RealMadrid"` | `"Real"` |
| Barcelona | `"Barcelona"` | - |
| Liverpool | `"Liverpool"` | - |
| Man United | `"Man United"` | - |
| Man City | `"Man city"` | ⚠️ Note lowercase 'c' |
| Chelsea | `"Chelsea"` | - |
| Arsenal | `"Arsenal"` | - |
| Bayern | `"Bayern"` | - |
| PSG | `"PSG"` | - |
| Osasuna | `"Osasuna"` | - |

---

## Fallback Strategy

### If Team Logo Not in Assets:

1. **Use `"RealMadrid"` as placeholder**
2. **Add TODO comment**:
   ```swift
   FSIconContainer(
       customIcon: "RealMadrid",  // TODO: Replace with actual [TeamName] logo
       size: .s16
   )
   ```
3. **Request asset addition** from design team

---

## Enforcement

### Pre-Code Checklist:

- [ ] Check `Assets.xcassets/TeamLogos/` directory
- [ ] Use exact case-sensitive name from asset
- [ ] Test in preview/simulator
- [ ] Add TODO if using fallback placeholder

### Validation Command:

```bash
# Find available team logos
ls Assets.xcassets/TeamLogos/*.imageset | sed 's|.*/||' | sed 's/.imageset//'

# Search for specific team
ls Assets.xcassets/TeamLogos/ | grep -i "madrid"
```

---

## Common Pitfalls

### ❌ DON'T:
- Guess team logo names
- Use spaces in names (`"Real Madrid"`)
- Use hyphens or underscores (`"real-madrid"`)
- Assume shortened names exist (`"ManU"` instead of `"Man United"`)
- Forget case sensitivity (`"realmadrid"` vs `"RealMadrid"`)

### ✅ DO:
- Check Assets directory first
- Use exact asset name
- Use fallback with TODO if needed
- Test visually in preview
- Keep ASSET_NAMING_RULES.md updated

---

## Future Maintenance

When new team logos are added:

1. Update `ASSET_NAMING_RULES.md` with new entries
2. Update category counts in this summary
3. Add to quick reference table if commonly used
4. Validate all TODO comments for potential replacement

---

**Next Review Date**: When new assets are added to TeamLogos directory
