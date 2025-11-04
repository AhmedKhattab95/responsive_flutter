# Quick Reference: Adaptive vs Responsive Modes

## Layout Behavior Comparison

### Responsive Mode (Mobile-First)
```
ALL DEVICES:
┌─────────────┐
│   Master    │  →  Tap  →  ┌─────────────┐
│   (Grid)    │              │   Detail    │
│             │              │  (Full)     │
└─────────────┘              └─────────────┘

✓ Bottom navigation everywhere
✓ Full-screen details
✓ Grid layouts
✓ Simple navigation
```

### Adaptive Mode (Productivity)
```
ALL DEVICES:
┌─────────────┐
│   Master    │  →  Tap  →  ┌────┬────────┐
│   (List)    │              │Mast│ Detail │
│             │              │er  │ (Full) │
└─────────────┘              └────┴────────┘

✓ Bottom nav (phone) / Rails (tablet+)
✓ Side-by-side everywhere
✓ Context preserved
✓ Fast switching
```

---

## When to Use Each Mode

### Use Responsive Mode For:
- 📱 Content consumption apps
- 🎮 Games and media
- 📚 Reading apps
- 🎨 Creative apps
- Apps where focus matters

### Use Adaptive Mode For:
- 📧 Email clients
- 💬 Messaging apps
- 📰 News readers
- 🛒 Shopping apps
- 📊 Productivity tools
- Apps where context matters

---

## Device Behavior Quick View

| Device | Responsive | Adaptive |
|--------|-----------|----------|
| **Phone Portrait** | Bottom Nav → Full Detail | Bottom Nav → Side-by-side |
| **Phone Landscape** | Bottom Nav → Full Detail | Bottom Nav → Side-by-side |
| **Tablet** | Bottom Nav → Full Detail | Rail → Side-by-side |
| **Desktop** | Bottom Nav → Full Detail | Extended Rail → Side-by-side |
| **Foldable** | Bottom Nav → Full Detail | Side-by-side always |

---

## Code Examples

### Switch Modes
```dart
// Responsive (mobile-first)
ResponsiveConfig.instance.setLayoutMode(LayoutMode.responsive);

// Adaptive (productivity)
ResponsiveConfig.instance.setLayoutMode(LayoutMode.adaptive);

// Auto (smart selection)
ResponsiveConfig.instance.setLayoutMode(LayoutMode.auto);
```

### Check Current Mode
```dart
bool isAdaptive = ResponsiveConfig.instance.shouldUseAdaptive(context);

if (isAdaptive) {
  // Side-by-side layout
} else {
  // Full-screen layout
}
```

---

## Layout Dimensions

### Responsive Mode
```
Detail Screen:
┌──────────────────┐
│                  │
│   Full Width     │
│   Full Height    │
│                  │
└──────────────────┘
```

### Adaptive Mode
```
Side-by-Side:
┌─────┬────────────┐
│ 300 │  Expanded  │
│ px  │   Width    │
│     │            │
└─────┴────────────┘
```

---

## User Experience

### Responsive Mode UX
- **Pros:** Simple, familiar, mobile-friendly
- **Cons:** More taps to switch items
- **Feel:** Like a standard mobile app

### Adaptive Mode UX
- **Pros:** Fast, context-aware, efficient
- **Cons:** Less screen space for detail on small phones
- **Feel:** Like a desktop application

---

## Performance

| Aspect | Responsive | Adaptive |
|--------|-----------|----------|
| **Navigation Speed** | Slower (2-4 actions) | Faster (1 action) |
| **Context Loss** | Yes (navigate away) | No (always visible) |
| **Screen Usage** | 100% for one thing | Split between two |
| **Best For** | Focus | Multitasking |

---

## Visual Comparison

### Responsive: Full-Screen Focus
```
Step 1: Master        Step 2: Detail
┌────────────┐       ┌────────────┐
│            │       │            │
│  Item 1    │  →→   │  Detail 1  │
│  Item 2    │       │            │
│  Item 3    │       │  [Back]    │
└────────────┘       └────────────┘
```

### Adaptive: Side-by-Side Context
```
Step 1: Master              Step 2: Both Visible
┌────────────┐             ┌────┬───────┐
│            │             │ I1 │Det 1  │
│  Item 1    │  →→         │►I2 │       │
│  Item 2    │             │ I3 │       │
│  Item 3    │             └────┴───────┘
└────────────┘
```

---

## Testing Checklist

### Responsive Mode
- [ ] Bottom nav on all devices
- [ ] Grid layout works
- [ ] Full-screen detail appears
- [ ] Back button returns to list
- [ ] Smooth transitions

### Adaptive Mode
- [ ] Bottom nav on phone
- [ ] Rails on tablet/desktop
- [ ] Side-by-side on all devices
- [ ] Master always 300px
- [ ] Detail expands properly
- [ ] Both panes scroll independently

---

## Quick Decision Guide

**Choose Responsive if:**
- Users need to focus on one thing at a time
- Content is primary (reading, viewing)
- Simple navigation is preferred
- Mobile-first approach

**Choose Adaptive if:**
- Users need to see multiple things
- Productivity is important
- Quick item switching is needed
- Desktop-like experience wanted

---

## Summary

| Feature | Responsive | Adaptive |
|---------|-----------|----------|
| **Navigation** | Bottom Nav | Bottom Nav + Rails |
| **Layout** | Full Screen | Side-by-Side |
| **Context** | Lost on navigation | Always preserved |
| **Speed** | 2-4 taps per item | 1 tap per item |
| **Best Device** | Phone | All devices |
| **Use Case** | Consumption | Productivity |

**Both modes are production-ready and work on all devices!** ✨

