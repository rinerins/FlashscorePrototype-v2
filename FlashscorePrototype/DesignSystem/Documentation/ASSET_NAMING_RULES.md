# FlashScore Asset Naming Rules

**Last Updated**: 2026-01-13

## 🚨 CRITICAL RULE: Asset Name Validation

**ALWAYS verify asset names exist in Assets.xcassets before using them in code.**

When writing code that references team logos, flags, icons, or any assets, you MUST:

1. **Check the actual asset name** in `Assets.xcassets` directory
2. **Use the exact name** as it appears in the directory (case-sensitive)
3. **Never guess or invent** asset names based on team names
4. **Use fallback placeholder** if no match exists

---

## Team Logo Naming Convention

### Rule: Match Exact Asset Name

Team logos in code MUST match the exact folder name in:
```
Assets.xcassets/TeamLogos/[TeamName].imageset
```

### ❌ WRONG Examples:

```swift
// DO NOT DO THIS - guessing names
FSIconContainer(customIcon: "Real Madrid", size: .s16)  // ❌ Has space
FSIconContainer(customIcon: "real-madrid", size: .s16)  // ❌ Wrong format
FSIconContainer(customIcon: "real_madrid", size: .s16)  // ❌ Wrong separator
```

### ✅ CORRECT Examples:

```swift
// Always check Assets.xcassets/TeamLogos/ first
FSIconContainer(customIcon: "RealMadrid", size: .s16)   // ✅ Exact match
FSIconContainer(customIcon: "Real", size: .s16)         // ✅ Alternative name
FSIconContainer(customIcon: "Barcelona", size: .s16)    // ✅ Exact match
FSIconContainer(customIcon: "Liverpool", size: .s16)    // ✅ Exact match
```

---

## Available Team Logos

**Full list** (as of 2026-01-13):

### Football/Soccer Teams:
- `AC Milan`
- `Ajax`
- `Arsenal`
- `Aston vila`
- `Augsburg`
- `Barcelona`
- `Barnsley`
- `Bayern`
- `Bielefeld`
- `Bournemouth`
- `Brentford`
- `Brighton`
- `Bromwich`
- `Burnley`
- `Chelsea`
- `Crystal Palace`
- `Derby`
- `Dortmund`
- `Everton`
- `FortunaLigaSpartaPraha`
- `Frankfurt`
- `Freiburg`
- `Fulham`
- `Hertha`
- `Hoffenheim`
- `Koln`
- `Lazio`
- `Leeds`
- `Leicester`
- `Leipzig`
- `Leverkusen`
- `Liverpool`
- `Mainz`
- `Man city`
- `Man United`
- `Monchengladbach`
- `Newcastle`
- `Norwitch`
- `Osasuna`
- `PSG`
- `Rangers`
- `Real` ⭐ (Use this for Real Madrid)
- `RealMadrid` ⭐ (Alternative)
- `Rijeka`
- `Sevilla`
- `Shefield`
- `Southampton`
- `Sparta Praha`
- `Stuttgart`
- `Swansea`
- `Tottenham`
- `Union`
- `Valencia`
- `Villarreal`
- `Watford`
- `Westham`
- `Wolfsburg`
- `Wolves`

### Czech Teams:
- `Bohemians 1905`
- `Brno`
- `Dukla`
- `ExtraligaLiberec`
- `Hradec`
- `Jablonec`
- `Karlovy Vary`
- `Kometa Brno`
- `Liberec`
- `Litvinov`
- `Mountfield`
- `Olomouc`
- `Opava`
- `Ostrava`
- `Pardbubice`
- `Pardubice`
- `Plzen`
- `Sigma Olomouc`
- `Slavia Praha`
- `Taborsko`
- `Teplice`
- `Trinec`
- `Vitkovice`
- `Zlin`

### Basketball Teams (NBA):
- `Chicago Bulls`
- `Dallas Mavericks`
- `Denver Nuggets`
- `Houston Rockets`
- `LA Clippers`
- `LA Lakers`
- `Oklahoma City Thunders`
- `Portland Trail Blazers`
- `Utah Jazz`

### Hockey Teams (NHL):
- `Anaheim Ducks`
- `Calgary Flames`
- `Chicago Blackhawks`
- `Colorado Avalanche`
- `Dallas Stars`
- `Edmonton Oilers`
- `Los Angeles Kings`
- `Minnesota Wild`
- `Nashville Predators`
- `New York Islanders`
- `Philadelphia Flyers`
- `San Jose Sharks`
- `St Louis Blues`
- `Tampa Bay Lightning`
- `Vancouver Canucks`
- `Vegas Golden Knights`
- `Winnipeg Jets`

### Baseball Teams (MLB):
- `Boston Red Sox`
- `Chicago White Sox`
- `Los Angeles Angels`
- `Los Angeles Dodgers`
- `Minnesota Twins`
- `New York Yankees`

### AFL Teams:
- `Carlton Blues`
- `Gold Coast Suns`
- `Sydney Swans`
- `West Coast Eagles`

---

## Default Fallback Placeholder

**If no exact match exists, use:**

```swift
// Real Madrid fallback options (in order of preference):
1. "RealMadrid"  // Preferred
2. "Real"        // Alternative
```

**For other teams without assets:**
- Use `"RealMadrid"` as a generic placeholder
- Add a `// TODO: Replace with actual [TeamName] logo` comment

### Example with Fallback:

```swift
// Team not in assets - using fallback
FSIconContainer(
    customIcon: "RealMadrid",  // TODO: Replace with actual Girona logo
    size: .s16
)
```

---

## Validation Workflow

### Before Writing Code:

1. **Search Assets**:
   ```bash
   ls Assets.xcassets/TeamLogos/ | grep -i "madrid"
   ```

2. **Find Exact Name**:
   ```bash
   find Assets.xcassets/TeamLogos -name "*Madrid*"
   ```

3. **Use Exact Match**:
   ```swift
   // Found: "RealMadrid.imageset"
   FSIconContainer(customIcon: "RealMadrid", size: .s16)
   ```

### Common Mistakes to Avoid:

| ❌ Wrong | ✅ Correct | Reason |
|---------|-----------|---------|
| `"real madrid"` | `"RealMadrid"` | No spaces allowed |
| `"Real Madrid"` | `"RealMadrid"` | No spaces allowed |
| `"realmadrid"` | `"RealMadrid"` | Wrong capitalization |
| `"real-madrid"` | `"RealMadrid"` | No hyphens |
| `"ManUtd"` | `"Man United"` | Use full asset name |
| `"ManCity"` | `"Man city"` | Watch capitalization |

---

## Other Asset Categories

### Flags
**Location**: `Assets.xcassets/Flags/`

Examples: `England`, `Spain`, `World`, etc.

```swift
FSIconContainer(flag: "Spain", size: .m24, shape: .circle)
```

### Icons
**Location**: `Assets.xcassets/Icons/`

Examples: `sport-soccer`, `ai-prediction`, etc.

```swift
FSIconContainer(customIcon: "sport-soccer", size: .s14)
```

### Tournament Logos
**Location**: `Assets.xcassets/TournamentLogos/`

Examples: `LaLiga`, `PremierLeague`, etc.

### Bookmaker Logos
**Location**: `Assets.xcassets/BookmakerLogos/`

Examples: `bet365`, `betway`, etc.

---

## Implementation Checklist

When adding team references in code:

- [ ] Search `Assets.xcassets/TeamLogos/` for exact name
- [ ] Use exact case-sensitive name from directory
- [ ] If not found, use `"RealMadrid"` fallback
- [ ] Add TODO comment if using fallback
- [ ] Never guess or invent asset names
- [ ] Test in preview/simulator to verify asset loads

---

## Quick Reference: Real Madrid

**Available Options:**
1. ✅ `"Real"` - Short name
2. ✅ `"RealMadrid"` - Full name (preferred)

**DO NOT USE:**
- ❌ `"Real Madrid"` (has space)
- ❌ `"real-madrid"` (wrong format)
- ❌ `"RealMadridCF"` (not in assets)

---

**Rule enforcement**: This is a CRITICAL rule. Asset name mismatches cause runtime errors and missing images in the app.
