# Available Icon Assets

**Purpose**: Reference list of all icons available in Assets.xcassets/Icons/

**Last Updated**: 2026-01-14

## How to Use This File

Before implementing a component that uses icons:
1. **Search this file** for keywords related to the icon you need
2. **Use the exact name** listed below
3. **If icon doesn't exist**: Use placeholder + TODO comment

## Quick Search

Use Cmd+F to search this file for keywords:
- Search "whistle" → Found: `incidents-whistle`
- Search "stadium" → Not found → Use placeholder
- Search "card" → Found: `incidents-yellow-card`, `incidents-red-card`, etc.

---

## Action Icons (action-*)

### Navigation
- action-navigation-add
- action-navigation-arrow-left
- action-navigation-back
- action-navigation-chevron-down
- action-navigation-chevron-left
- action-navigation-chevron-right
- action-navigation-chevron-up
- action-navigation-live
- action-navigation-news
- action-navigation-settings
- action-navigation-up
- ai-prediction

### State
- action-state-checkmark
- action-state-checkmark-minimal
- action-state-connection-error
- action-state-error-app
- action-state-favorite
- action-state-favorite-active
- action-state-gift
- action-state-light-mode
- action-state-warning-mono

### Video
- action-video-airplay
- action-video-chapters
- action-video-exit-fullscreen
- action-video-forward-15-sec
- action-video-fullscreen
- action-video-locked

### Other Actions
- action-calendar
- action-external-link
- action-list-quick-settings
- action-list-table-simple
- action-repeat
- action-search
- action-share
- action-table
- action-voice-keyboard

---

## Incidents Icons (incidents-*)

### Match Events
- incidents-assist
- incidents-assist-alt
- incidents-corner
- incidents-substitution
- incidents-var
- incidents-whistle ✅ (Referee whistle)

### Cards
- incidents-red-card
- incidents-red-card-second
- incidents-yellow-card

### Goals (Sport-Specific)
- incidents-goal-aussie-ball
- incidents-goal-floorball
- incidents-goal-futsal
- incidents-goal-goalkeeper
- incidents-goal-handball
- incidents-goal-hockey
- incidents-goal-hockey-alt
- incidents-goal-own-goal
- incidents-goal-soccer

### Penalties
- incidents-penalty
- incidents-penalty-2
- incidents-penalty-5
- incidents-penalty-10
- incidents-penalty-end-10
- incidents-pk-goal
- incidents-pk-miss

### Ratings
- incidents-rating
- incidents-rating-average

### Serves (Sport-Specific)
- incidents-serve-american-football
- incidents-serve-badminton
- incidents-serve-baseball
- incidents-serve-baseball-bat
- incidents-serve-cricket-ball
- incidents-serve-cricket-bat
- incidents-serve-dart
- incidents-serve-pesapallo-bat
- incidents-serve-ping-pong
- incidents-serve-tennis
- incidents-serve-volleyball

### Other Incidents
- incidents-arrow
- incidents-arrow-down
- incidents-arrow-narrow
- incidents-audio
- incidents-audio-live
- incidents-behind
- incidents-commentator
- incidents-injuries
- incidents-injury
- incidents-lineup
- incidents-next-stage
- incidents-shift
- incidents-shift-up
- incidents-stopwatch
- incidents-transfers
- incidents-tv
- incidents-warning

---

## Icon-* Prefix

### Favorite
- icon-favorite (Star icon commonly used in buttons)

---

## Sport Icons (sport-*)

**Note**: Add sport icons here as they are discovered in Assets

---

## Missing Icons - Common Needs

These icons are commonly needed but DON'T exist yet in Assets:

### Venue/Stadium
- ❌ No stadium icon
- ❌ No venue icon
- 🔄 **Placeholder**: Use `action-navigation-news` with TODO

### Capacity
- ❌ No capacity icon
- ❌ No seating icon
- 🔄 **Placeholder**: Use `action-state-gift` with TODO

### Attendance/Spectators
- ❌ No attendance icon
- ❌ No spectators/people icon
- 🔄 **Placeholder**: Use `action-state-gift` with TODO

---

## How to Update This File

When new icons are added to Assets.xcassets/Icons/:

1. Run this command to get all icon names:
```bash
find Assets.xcassets/Icons -name "*.imageset" | sed 's/.*\///' | sed 's/\.imageset$//' | sort
```

2. Add new icons to the appropriate category
3. Update "Last Updated" date at top
4. Keep categories alphabetized

---

## Naming Patterns

Icons in Assets follow these patterns:

- **action-[category]-[name]**: UI actions and controls
- **incidents-[name]**: Match events, cards, goals, etc.
- **icon-[name]**: Generic UI icons
- **sport-[name]**: Sport-specific icons (team logos, sport symbols)

---

## Quick Reference Card

```
Need a referee icon?    → incidents-whistle ✅
Need a stadium icon?    → ❌ Use placeholder: action-navigation-news + TODO
Need a capacity icon?   → ❌ Use placeholder: action-state-gift + TODO
Need a card icon?       → incidents-yellow-card, incidents-red-card ✅
Need a favorite icon?   → icon-favorite ✅
Need a calendar icon?   → action-calendar ✅
Need a search icon?     → action-search ✅
```

---

**Golden Rule**:
> **ALWAYS search this file before using an icon.**
> **If not found here, use a placeholder icon + TODO comment.**
> **NEVER make up icon names that don't exist in Assets.**
