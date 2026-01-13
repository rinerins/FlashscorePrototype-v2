# _INDEX.md Maintenance Strategy

## Current Reality: Yes, Manual Updates Required

**Truth**: Maintaining `_INDEX.md` does add overhead. Every new component = update the index.

**Question**: Is this worth it?

---

## The Honest Tradeoff

### ⚖️ Cost vs Benefit Analysis

#### Cost (Time Investment):
- **Per new component**: ~3-5 minutes to document
  - Add component name, location, purpose
  - Write usage example
  - Document props and variants
  - Add "When to use/not use" guidance

- **Annual estimate** (assuming 20 new components/year):
  - 20 components × 4 minutes = 80 minutes/year

#### Benefit (Time Saved):
- **Component discovery**: Instant vs 5-10 minutes searching codebase
- **Prevents duplicates**: Each duplicate costs 2-3 hours to refactor later
- **Onboarding**: New dev learns system in 30 minutes vs 2-3 days
- **Decision clarity**: Prevents wrong component choice (costly to fix)

**Annual savings** (conservative estimate):
- Prevent just 2 duplicate components: 4-6 hours saved
- Faster discovery (5 min/day × 200 work days): 16+ hours saved
- Better onboarding (2 new devs/year): 6+ hours saved per dev

**ROI**: 80 minutes invested → 25+ hours saved ✅

---

## When to Update _INDEX.md

### ✅ MUST Update For:

1. **New reusable components** (used 3+ times)
   - FSButton, FSBadge, FSMatchPrediction, etc.
   - These become part of the design system

2. **New design tokens**
   - Colors, spacing, typography changes

3. **New critical rules**
   - Asset naming conventions
   - Icon usage patterns

4. **Deprecated components**
   - Mark as deprecated in index
   - Provide migration path

### ⏩ Can SKIP For:

1. **One-off custom views** (specific to single feature)
   - Custom match detail layouts
   - Unique onboarding screens
   - Feature-specific compositions

2. **Internal component helpers** (not meant for reuse)
   - Private subviews within a component
   - View extensions used in one place

3. **Experimental/WIP components**
   - Add to index when promoted to "stable"

4. **Temporary prototypes**
   - Document only when approved for production

---

## Update Workflow (Streamlined)

### Option 1: Update as You Build (Current Approach)
```
1. Create component file
2. Write component code
3. Add to _INDEX.md immediately
4. Add usage example to index
5. Create Preview
```

**Pros**: Never forget, always current
**Cons**: Context switching during development

---

### Option 2: Batch Updates (Alternative)
```
1. Create multiple components
2. Mark with // TODO: Add to _INDEX.md
3. At end of sprint/week, update all at once
```

**Pros**: Less context switching
**Cons**: Risk forgetting, outdated index temporarily

---

### Option 3: Template-Based (Recommended)
Create component template with index entry pre-filled:

```markdown
## Component Template

File: MyComponent.swift
```swift
// ... component code ...
```

_INDEX.md entry (copy to index):
```markdown
### MyComponent
**Location**: `DesignSystem/Components/.../MyComponent.swift`
**Purpose**: [FILL IN]
**Usage**:
\`\`\`swift
MyComponent(...)
\`\`\`
**When to Use**: [FILL IN]
```

**Pros**: Faster, consistent formatting
**Cons**: Initial template setup time

---

## Automation Ideas (Future)

### 🤖 Potential Tooling:

1. **Xcode Template**
   - Create component → auto-generates index entry
   - Still needs manual description filling

2. **Swift DocC Integration**
   - Generate index from code documentation
   - Requires strict doc comment standards

3. **CI Check**
   - Fail build if new component file without index entry
   - Forces discipline

4. **Script Generator**
   ```bash
   ./generate-index-entry.sh FSMatchPrediction
   # Outputs markdown to paste into _INDEX.md
   ```

---

## Recommended Approach

### ✅ Best Practice:

**Update index immediately after component is stable**

**When**:
- Component has preview ✓
- Component code reviewed ✓
- Component works as expected ✓
→ **THEN update _INDEX.md**

**Why**:
- Fresh in your mind
- All details available
- Won't forget later

**How** (2-minute process):
1. Copy previous component entry as template
2. Update: name, location, purpose, example
3. Write 1-2 sentence "When to use"
4. Done ✓

---

## Maintenance Checklist

### Weekly:
- [ ] Review new components added
- [ ] Ensure all have index entries
- [ ] Update outdated examples

### Monthly:
- [ ] Check for deprecated components
- [ ] Update usage examples if patterns changed
- [ ] Review "When to use" guidance still accurate

### Quarterly:
- [ ] Full index audit
- [ ] Clean up unused components
- [ ] Update design token documentation

---

## The Alternative: No Index

**What happens without _INDEX.md?**

**Month 1-3**: Fine, small team remembers everything

**Month 4-6**:
- "Did we build a button component?"
- "Which spacing value should I use?"
- Duplicates start appearing

**Month 7-12**:
- 3 different button components
- Hardcoded colors everywhere
- New devs confused
- Design system breaks down

**Cost**: Hundreds of hours in refactoring debt

---

## Conclusion

### Yes, I Update _INDEX.md Every Time ✅

**Why**: Because the alternative is worse

**The Math**:
- 4 minutes per component to document
- vs
- Hours of confusion and duplication later

**The Rule**:
> If a component is reusable and part of the design system,
> it MUST be in _INDEX.md.
>
> If it's not documented, it doesn't exist to other developers.

---

## Personal Recommendation

**Keep updating _INDEX.md**, but use these shortcuts:

1. **Template approach** (copy previous entry, modify)
2. **Update immediately** after component works
3. **Skip one-off views** that aren't reusable
4. **Use TODO comments** if you must defer
5. **Block 10 minutes weekly** to catch up

**Net time**: ~5 minutes per component
**Value**: Priceless for team productivity

---

**Bottom line**: Yes, I update it every time. It's overhead, but it's **essential overhead** - like writing tests or code comments. The design system depends on it.
