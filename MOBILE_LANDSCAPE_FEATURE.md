# Mobile Landscape Side-by-Side Layout

## Feature Added

In **Adaptive Mode**, when a mobile phone is in **landscape orientation** and an item is selected, the layout now shows a **side-by-side master-detail view** instead of full-screen detail.

---

## Behavior Matrix

### Adaptive Mode - Phone Landscape

| State | Portrait | Landscape |
|-------|----------|-----------|
| **No Selection** | Master (list) | Master (list) |
| **Item Selected** | Full-screen detail | **Side-by-side** (master + detail) |

### All Device Behaviors (Adaptive Mode)

| Device | Orientation | No Selection | Item Selected |
|--------|-------------|--------------|---------------|
| **Phone** | Portrait | Master only | Full-screen detail |
| **Phone** | **Landscape** | Master only | **Side-by-side** ✨ |
| **Tablet** | Any | Master only | Side-by-side |
| **Desktop** | Any | Master only | Side-by-side |
| **Foldable** | Any | Side-by-side | Side-by-side |

---

## How It Works

The code now checks three conditions for showing side-by-side layout:

```dart
// 1. Foldable devices (always side-by-side)
if (context.isFoldableDevice) {
  return sideBySideLayout();
}

// 2. Phone in landscape with selection (NEW!)
if (context.isPhone && context.isLandscape && selectedItem != null) {
  return sideBySideLayout();
}

// 3. Tablet/Desktop with selection
if ((context.isTablet || context.isDesktop) && selectedItem != null) {
  return sideBySideLayout();
}
```

---

## Visual Example

### Portrait Phone (Adaptive Mode)
```
┌─────────────┐
│   Master    │
│   (List)    │
│             │
│             │
└─────────────┘
     ↓ tap item
┌─────────────┐
│   Detail    │
│  (Full)     │
│             │
│             │
└─────────────┘
```

### Landscape Phone (Adaptive Mode) - NEW BEHAVIOR
```
┌──────────────────────────────────┐
│         Master                   │
│         (List)                   │
│                                  │
└──────────────────────────────────┘
              ↓ tap item
┌──────────────────────────────────┐
│  Master  │  Detail               │
│ (List)   │  (Side-by-side)       │
│   300px  │  Expanded             │
└──────────────────────────────────┘
```

---

## Use Cases

This feature is perfect for:

1. **Video Apps** - Show playlist + player side-by-side in landscape
2. **Email Apps** - Show inbox + message side-by-side when phone is rotated
3. **Shopping Apps** - Show product list + details in landscape
4. **Social Media** - Show feed + post details side-by-side
5. **Document Readers** - Show outline + content in landscape

---

## Testing

### How to Test This Feature:

1. **Set Adaptive Mode**
   ```dart
   ResponsiveConfig.instance.setLayoutMode(LayoutMode.adaptive);
   ```
   Or go to Settings → Layout Configuration → Select "Adaptive"

2. **Use Phone Emulator**
   - Start with portrait orientation
   - Tap an item → sees full-screen detail
   - Press back → returns to list

3. **Rotate to Landscape**
   - Tap an item → sees side-by-side layout
   - Master list shows on left (300px width)
   - Detail shows on right (expanded)

4. **Navigate Between Items**
   - Tap different items in master list
   - Detail pane updates
   - Both panes remain visible

---

## Responsive Mode Behavior

**Note:** This feature is **only active in Adaptive Mode**.

In **Responsive Mode**, landscape phones still show full-screen details (not side-by-side) to maintain the mobile-first approach.

---

## Code Location

The logic is in:
- `lib/responsive_kit/core/widgets/app_pages.dart`
- `_MasterDetailPage.build()` method
- Lines ~155-195

---

## Technical Details

### Master Pane Width
- Fixed at **300px** for consistency
- Same width as tablet/desktop side-by-side

### Detail Pane
- Uses `Expanded` widget
- Takes remaining screen width
- Scrollable if content is long

### Divider
- `VerticalDivider(width: 1)` between panes
- Subtle visual separation
- Uses theme colors

---

## Benefits

✅ **Better Use of Space** - Landscape phones have more horizontal space
✅ **Improved UX** - No need to navigate back and forth
✅ **Consistent Experience** - Same pattern as tablets
✅ **Natural Behavior** - Feels right in landscape orientation
✅ **Easy Navigation** - Quick switching between items

---

## Comparison

### Before (Adaptive Mode - Landscape Phone)
- Tap item → Navigate to full-screen detail
- Press back → Return to list
- Tap another item → Navigate again

### After (Adaptive Mode - Landscape Phone)
- Tap item → Show side-by-side
- Tap another item → Detail updates instantly
- Both panes always visible
- Faster navigation

---

## Summary

Mobile phones in **landscape orientation** now get the **same side-by-side experience** as tablets when in **Adaptive Mode**, making better use of available screen space and providing a more efficient browsing experience.

**Adaptive Mode Landscape = Tablet-like Experience on Phone!** 🎉

