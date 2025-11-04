# Testing Mobile Landscape Side-by-Side Layout

## Quick Test Steps

### 1. Enable Adaptive Mode
```dart
ResponsiveConfig.instance.setLayoutMode(LayoutMode.adaptive);
```
Or: Settings → Layout Configuration → Select "Adaptive"

### 2. Use Phone Emulator

**Portrait Mode:**
1. Launch app on phone emulator (portrait)
2. Navigate to Inbox or Messages
3. Tap any item
4. ✅ Verify: Full-screen detail view appears
5. Press back button
6. ✅ Verify: Returns to list

**Landscape Mode:**
1. Rotate device to landscape (Ctrl+Left/Right Arrow)
2. Tap any item
3. ✅ Verify: Side-by-side layout appears
   - Left: Master list (300px width)
   - Right: Detail view (expanded)
4. Tap different items in the list
5. ✅ Verify: Detail updates without navigation
6. Both panes stay visible

### 3. Compare with Responsive Mode

Set to Responsive Mode:
```dart
ResponsiveConfig.instance.setLayoutMode(LayoutMode.responsive);
```

Landscape behavior:
- ✅ Verify: Still shows full-screen detail (not side-by-side)
- This is expected - responsive mode is mobile-first

---

## Expected Results

### Phone Portrait (Adaptive)
```
Master List
    ↓ tap
Full Screen Detail
    ↓ back
Master List
```

### Phone Landscape (Adaptive) ⭐ NEW
```
Master List
    ↓ tap
┌──────────┬────────────────┐
│  Master  │    Detail      │
│  (300px) │  (Expanded)    │
└──────────┴────────────────┘
```

### Tablet/Desktop (Adaptive)
```
Master List
    ↓ tap
┌──────────┬────────────────┐
│  Master  │    Detail      │
│  (300px) │  (Expanded)    │
└──────────┴────────────────┘
```

---

## Test Checklist

### Portrait Mode Tests
- [ ] Can see master list
- [ ] Tapping item shows full-screen detail
- [ ] Back button returns to list
- [ ] Can navigate between different items

### Landscape Mode Tests
- [ ] Can see master list
- [ ] Tapping item shows side-by-side layout
- [ ] Master list is 300px wide
- [ ] Detail pane is expanded
- [ ] Vertical divider is visible
- [ ] Can tap different items without losing context
- [ ] Both panes scroll independently

### Rotation Tests
- [ ] Portrait → Landscape transitions smoothly
- [ ] Landscape → Portrait transitions smoothly
- [ ] Selected item persists during rotation
- [ ] No crashes or errors

### Navigation Tests
- [ ] Bottom navigation works in both orientations
- [ ] Can switch between pages
- [ ] Layout adapts when switching pages
- [ ] State is maintained

---

## Common Issues & Solutions

### Issue: Still seeing full-screen in landscape
**Solution:** Make sure you're in Adaptive mode, not Responsive mode

### Issue: Master pane too wide/narrow
**Solution:** Check that width is set to 300 in the code

### Issue: Detail pane not scrolling
**Solution:** Verify SingleChildScrollView is in detail pane

### Issue: Panes not appearing side-by-side
**Solution:** 
1. Verify device is in landscape (isLandscape = true)
2. Verify item is selected (selectedItem != null)
3. Verify in adaptive mode (isAdaptive = true)

---

## Device-Specific Testing

### iPhone SE (Small Phone)
- Portrait: Full screen works well
- Landscape: 300px master might feel cramped but functional

### iPhone 14 Pro (Standard Phone)
- Portrait: Full screen optimal
- Landscape: Side-by-side works great

### iPhone 14 Pro Max (Large Phone)
- Portrait: Full screen with lots of space
- Landscape: Side-by-side is perfect, feels like tablet

### iPad Mini (Small Tablet)
- Portrait: Side-by-side or master only
- Landscape: Side-by-side when item selected

---

## Debug Tips

Add this to your detail pane to verify layout mode:

```dart
Container(
  padding: EdgeInsets.all(8),
  color: Colors.blue.withOpacity(0.1),
  child: Text(
    'Device: ${context.isPhone ? "Phone" : context.isTablet ? "Tablet" : "Desktop"}\n'
    'Orientation: ${context.isLandscape ? "Landscape" : "Portrait"}\n'
    'Mode: ${ResponsiveConfig.instance.shouldUseAdaptive(context) ? "Adaptive" : "Responsive"}',
    style: TextStyle(fontSize: 10),
  ),
)
```

---

## Performance Check

- [ ] Rotation is smooth (no lag)
- [ ] Tapping items updates instantly
- [ ] No memory leaks when rotating
- [ ] Animations are fluid
- [ ] No rebuild issues

---

## Accessibility Testing

- [ ] Screen reader announces layout changes
- [ ] Focus management works in both orientations
- [ ] Keyboard navigation works
- [ ] Text scales properly
- [ ] Touch targets are adequate

---

## Visual Polish

- [ ] Divider is visible but subtle
- [ ] Master/detail proportions look good
- [ ] Scrollbars appear when needed
- [ ] AppBar titles are appropriate
- [ ] Back button shows/hides correctly
- [ ] Theme colors are consistent

---

## Success Criteria

✅ Portrait: Traditional phone experience
✅ Landscape: Tablet-like side-by-side
✅ Smooth transitions between orientations
✅ No layout jumps or glitches
✅ Intuitive and responsive

---

## Next Steps After Testing

1. Test with real devices (not just emulator)
2. Test with different content lengths
3. Test with images/media in detail pane
4. Test rapid rotation (stress test)
5. Test with accessibility features enabled
6. Get user feedback on the experience

