# Quick Reference: Timetable View Options

## Default Setup (Automatic)

Your existing code automatically uses the new modern design:

```jsx
import LecturerLoad from 'views/Timetable/GenerationConfig/LecturerLoad';

<LecturerLoad 
    semesterId={semesterId}
    staffId={staffId}
    studyType="TAUGHT"
/>
```

**Result**: Modern timetable with List View ⇄ Week View toggle

---

## Three View Options Available

### 1. 🎨 Modern View (New Default)

**Best for**: Day-to-day timetable viewing, mobile users, quick overview

**Features**:
- ✅ List View: Detailed day-by-day breakdown with statistics
- ✅ Week View: Side-by-side calendar showing full week
- ✅ Real-time status: LIVE NOW, UPCOMING, COMPLETED badges
- ✅ Statistics dashboard: Days • Classes • Slots • Teaching Hours
- ✅ Modern Material-UI cards with animations
- ✅ Fully responsive (mobile ↔ desktop)

```jsx
import LecturerLoad from 'views/Timetable/GenerationConfig/LecturerLoad';

<LecturerLoad 
    semesterId={semesterId}
    staffId={staffId}
    studyType={studyType}
    staffName={staffName}  // Optional
/>
```

---

### 2. 📊 Classic Grid View (Legacy)

**Best for**: Users who prefer the original grid layout, printing

**Features**:
- ✅ Traditional grid layout with day columns
- ✅ Horizontal or vertical orientation
- ✅ Dense information display
- ✅ Familiar interface for existing users

```jsx
import LecturerLoadLegacy from 'views/Timetable/GenerationConfig/LecturerLoadLegacy';

<LecturerLoadLegacy 
    semesterId={semesterId}
    staffId={staffId}
    studyType={studyType}
    showHorizontal={true}  // or false for vertical
    setSemesterDetails={(name) => console.log(name)}
/>
```

---

### 3. 🔄 User-Selectable Views (Optional Wrapper)

**Best for**: Applications where users should choose their preferred view

**Features**:
- ✅ Toggle button: Modern ⇄ Classic
- ✅ All features of both views
- ✅ Smooth view transitions
- ✅ User choice preserved during session

```jsx
import LecturerLoadWithViews from 'views/Timetable/GenerationConfig/LecturerLoadWithViews';

<LecturerLoadWithViews 
    semesterId={semesterId}
    staffId={staffId}
    studyType={studyType}
    staffName={staffName}
    showHorizontal={true}
    setSemesterDetails={(name) => console.log(name)}
/>
```

**UI Shows**:
```
[Modern] [Classic]  ← User can toggle between views
```

---

## Component Comparison

| Feature | Modern View | Classic Grid | With Views Wrapper |
|---------|-------------|--------------|-------------------|
| List View | ✅ | ❌ | ✅ |
| Week View | ✅ | ❌ | ✅ |
| Grid Layout | ❌ | ✅ | ✅ |
| Real-time Status | ✅ | ❌ | ✅ |
| Statistics Dashboard | ✅ | ❌ | ✅ |
| Mobile Responsive | ✅✅ | ✅ | ✅✅ |
| Card Design | ✅ | ❌ | ✅ |
| User Choice | ❌ | ❌ | ✅ |
| Animations | ✅ | ❌ | ✅ |
| Compact Display | ❌ | ✅ | Both |

---

## Use Cases

### Use Modern View When:
- Building new features
- Mobile-first design is priority
- Users need real-time status info
- Want modern UI/UX
- Need multiple view perspectives

### Use Classic Grid When:
- Maintaining existing functionality
- Users strongly prefer original layout
- Need very dense information display
- Printing is primary use case

### Use Views Wrapper When:
- Want to give users choice
- Transitioning from old to new design
- Different users have different preferences
- Need both layouts available

---

## Migration Path

```
Current State:
LecturerLoad.jsx (old grid) → Used everywhere

After Migration:
LecturerLoad.jsx (new modern) → Automatic upgrade ✅
LecturerLoadLegacy.jsx (old grid) → Available if needed
LecturerLoadWithViews.jsx (both) → Optional wrapper
```

**No breaking changes** - all existing code continues to work!

---

## Quick Decision Guide

**Q: Should I change my existing code?**
A: No! It automatically uses the new design.

**Q: What if users want the old view?**
A: Import `LecturerLoadLegacy` instead, or use `LecturerLoadWithViews` to let them choose.

**Q: Can I use both views in the same app?**
A: Yes! Use `LecturerLoadWithViews` or import them separately for different pages.

**Q: Will the old grid view be removed?**
A: No, it's preserved as `LecturerLoadLegacy` indefinitely.

**Q: Are the new components tested?**
A: Yes, they use the same API and data structure as the original.

---

## Code Examples

### Example 1: Current Page (No Changes)
```jsx
// In LecturerLoadRoot.jsx - works as-is!
<LecturerLoad    
    key={this.state.controltable}
    setSemesterDetails={this.setSemesterDetails}
    semesterId={this.state.semesterId}
    studyType={this.state.studyType}
    showHorizontal={this.state.showHorizontal}
/>
```
**Result**: Shows new modern design automatically ✨

### Example 2: Explicit Legacy View
```jsx
import LecturerLoadLegacy from 'views/Timetable/GenerationConfig/LecturerLoadLegacy';

<LecturerLoadLegacy    
    key={this.state.controltable}
    setSemesterDetails={this.setSemesterDetails}
    semesterId={this.state.semesterId}
    studyType={this.state.studyType}
    showHorizontal={this.state.showHorizontal}
/>
```
**Result**: Shows original grid layout

### Example 3: Let Users Choose
```jsx
import LecturerLoadWithViews from 'views/Timetable/GenerationConfig/LecturerLoadWithViews';

<LecturerLoadWithViews    
    key={this.state.controltable}
    setSemesterDetails={this.setSemesterDetails}
    semesterId={this.state.semesterId}
    studyType={this.state.studyType}
    showHorizontal={this.state.showHorizontal}
    staffName="Dr. John Doe"
/>
```
**Result**: Shows toggle button + user's choice

---

## Visual Preview

### Modern View - List Mode
```
╔═══════════════════════════════════════════════╗
║  📅 Teaching Timetable - ADVENT 2025          ║
║  ┌────┬────┬────┬────┐  [List] [Week]        ║
║  │ 5  │ 42 │ 84 │ 42h│                        ║
║  │Days│Cls │Slot│Hrs │                        ║
║  └────┴────┴────┴────┘                        ║
╠═══════════════════════════════════════════════╣
║  Monday • 8 Classes • 2 Breaks                ║
║  ┌─────────────────────────────────────────┐  ║
║  │ 🔴 LIVE NOW  7:00-8:00 AM                │  ║
║  │ Introduction to Programming              │  ║
║  │ 📍 Main Campus • CS101                   │  ║
║  └─────────────────────────────────────────┘  ║
║  ┌─────────────────────────────────────────┐  ║
║  │ 🟡 UPCOMING  8:00-9:00 AM                │  ║
║  │ Data Structures                          │  ║
║  └─────────────────────────────────────────┘  ║
╚═══════════════════════════════════════════════╝
```

### Modern View - Week Mode
```
╔══════════════════════════════════════════════╗
║  📅 Teaching Timetable - ADVENT 2025         ║
║  [List] [Week]                               ║
╠═════╦═════╦═════╦═════╦═════╦═════╦═════════╣
║ MON ║ TUE ║ WED ║ THU ║ FRI ║ SAT ║ SUN     ║
║ 8cls║ 6cls║ 9cls║ 7cls║ 5cls║ 2cls║         ║
╠═════╬═════╬═════╬═════╬═════╬═════╬═════════╣
║ 🔴  ║     ║     ║     ║     ║     ║         ║
║CS101║     ║     ║     ║     ║     ║         ║
║     ║     ║     ║     ║     ║     ║         ║
╚═════╩═════╩═════╩═════╩═════╩═════╩═════════╝
```

### Classic Grid View
```
╔══════════════════════════════════════════════╗
║          ADVENT 2025 - Teaching Load         ║
╠═════╦═════╦═════╦═════╦═════╦═════╦═════════╣
║ MON │ TUE │ WED │ THU │ FRI │ SAT │ SUN     ║
╠═════╬═════╬═════╬═════╬═════╬═════╬═════════╣
║7:00 │     │     │     │     │     │         ║
║CS101│     │     │     │     │     │         ║
║Main │     │     │     │     │     │         ║
╠═════╬═════╬═════╬═════╬═════╬═════╬═════════╣
║8:00 │     │     │     │     │     │         ║
║     │     │     │     │     │     │         ║
╚═════╩═════╩═════╩═════╩═════╩═════╩═════════╝
```

---

**Need Help?** Check `.github/TIMETABLE_COMPONENTS_GUIDE.md` for full documentation.
