# Testing Guide: Multi-Page Detail View

## Quick Test Steps

### 1. Test Empty State

**Steps:**
1. Run app
2. Go to Settings → Layout Configuration
3. Select "Adaptive" mode
4. Navigate to Inbox or Messages
5. **DON'T** tap any item

**Expected Result:**
```
┌───────────────────┐
│                   │
│   📬  (large)     │
│                   │
│ No Item Selected  │
│                   │
│ Select an item... │
│                   │
│   ←  (arrow)      │
│                   │
└───────────────────┘
```

✅ Verify:
- Large inbox icon visible
- "No Item Selected" heading
- Instruction text below
- Arrow icon at bottom
- Center aligned
- Proper colors/opacity

---

### 2. Test Tab Navigation

**Steps:**
1. With adaptive mode active
2. Tap any item from list
3. Detail view appears with tabs

**Expected Result:**
```
┌──────────────────────┐
│ Email #1          ⋮  │ (App Bar)
├──────┬───┬───┬───────┤
│Detail│Not│Fil│Activity│ (Tab Bar)
├──────┴───┴───┴───────┤
│                      │
│   [Tab Content]      │
│                      │
└──────────────────────┘
```

✅ Verify:
- 4 tabs visible (Details, Notes, Files, Activity)
- First tab (Details) selected by default
- Blue underline on active tab
- Icons + labels on each tab

---

### 3. Test Each Tab

#### Details Tab
**Steps:** Already visible on item selection

**Expected:**
- Item information card
- Description card
- Info rows (Name, Section, Device, Status, Created)
- Scrollable content

#### Notes Tab
**Steps:** Tap "Notes" tab

**Expected:**
- Text field for new note (5 lines)
- "Save Note" button
- "Previous Notes" section
- 3 sample notes with dates
- Dividers between notes

#### Files Tab
**Steps:** Tap "Files" tab

**Expected:**
- 4 file items (PDF, Image, Text, Video)
- File icons, names, sizes
- Download button on each
- "Upload New File" button

#### Activity Tab
**Steps:** Tap "Activity" tab

**Expected:**
- 5 activity items
- Timeline format
- Icons (add, edit, person, check, comment)
- Timestamps for each activity
- Circular avatar for each item

---

### 4. Test Interactions

#### Switch Between Tabs
1. Tap different tabs
2. ✅ Content changes instantly
3. ✅ Active tab indicator moves
4. ✅ Previous content not visible

#### Scroll Content
1. On Details tab, scroll down
2. ✅ Content scrolls smoothly
3. Switch to Notes tab
4. ✅ Scroll resets to top

#### Button Actions
1. On Notes tab, tap "Save Note"
2. ✅ Snackbar shows "Note saved"
3. On Files tab, tap download icon
4. ✅ Snackbar shows "Download [filename]"

---

### 5. Test Side-by-Side Layout

**Phone Portrait:**
```
┌──────────────┐
│ Mast│ Detail │
│ er  │ [Tabs] │
│ 300 │        │
└──────────────┘
```

**Phone Landscape:**
```
┌──────────────────┐
│ Master│ Detail   │
│  300  │ [Tabs]   │
└──────────────────┘
```

✅ Verify:
- Master pane fixed at 300px
- Detail pane with tabs expands
- Both visible simultaneously
- Vertical divider between them

---

### 6. Test Item Switching

**Steps:**
1. Item #1 selected, viewing Details tab
2. Tap Item #2 in master list
3. Detail updates to Item #2

**Expected:**
- Details content updates to Item #2
- Tab remains on Details (doesn't reset)
- Smooth transition
- No flickering

**Then:**
4. Switch to Notes tab
5. Tap Item #3 in master list

**Expected:**
- Detail updates to Item #3
- Still on Notes tab
- Tab state preserved during item change

---

### 7. Test Empty → Selected Transition

**Steps:**
1. Start with empty state visible
2. Tap any item

**Expected:**
- Empty state disappears
- Detail view with tabs appears
- Smooth transition
- First tab (Details) active

**Then:**
8. Tap back button (on phone) or select item then deselect
9. ✅ Empty state reappears

---

### 8. Test on Different Devices

#### Phone Portrait (320-600px)
- ✅ Tabs fit in row
- ✅ Tab labels readable
- ✅ Content adapts
- ✅ Icons proper size

#### Phone Landscape (600-900px)
- ✅ More space for tabs
- ✅ Content flows better
- ✅ Side-by-side works

#### Tablet (900-1200px)
- ✅ Tabs have more space
- ✅ Content well spaced
- ✅ Cards use available width

#### Desktop (>1200px)
- ✅ Maximum content width
- ✅ Comfortable reading
- ✅ Proper margins

---

### 9. Test Theme Colors

#### Light Mode
- ✅ Tabs use light colors
- ✅ Active tab: blue
- ✅ Inactive tabs: gray
- ✅ Proper contrast

#### Dark Mode
- ✅ Tabs adjust to dark
- ✅ Active tab: lighter blue
- ✅ Cards have dark background
- ✅ Text readable

---

### 10. Test Accessibility

**Screen Reader:**
1. Enable TalkBack/VoiceOver
2. ✅ Tab names announced
3. ✅ Content described
4. ✅ Buttons labeled

**Touch Targets:**
1. ✅ Tabs minimum 48x48px
2. ✅ Buttons easy to tap
3. ✅ No overlapping targets

**Text Scaling:**
1. Increase system text size
2. ✅ Tab labels scale
3. ✅ Content readable
4. ✅ No overflow

---

## Common Issues & Solutions

### Issue: Tabs not visible
**Solution:** Check app bar has PreferredSize bottom

### Issue: Content not switching
**Solution:** Verify setState() called in _buildTabButton

### Issue: Empty state doesn't show
**Solution:** Ensure selectedItem == null check works

### Issue: Tab bar too crowded
**Solution:** Reduce tab count or use scrollable tabs

---

## Success Criteria

✅ Empty state displays beautifully when no selection
✅ 4 tabs visible and tappable
✅ Each tab shows unique content
✅ Active tab clearly indicated
✅ Smooth transitions between tabs
✅ Side-by-side layout works in adaptive mode
✅ Content scrolls properly
✅ Buttons trigger actions
✅ Works on all device sizes
✅ Theme colors apply correctly

---

## Performance Check

- [ ] Tab switching is instant (<100ms)
- [ ] No lag when selecting items
- [ ] Smooth scrolling
- [ ] No memory leaks
- [ ] Efficient rebuilds

---

## Visual Polish Check

- [ ] Consistent spacing
- [ ] Proper alignment
- [ ] Icon sizes appropriate
- [ ] Text hierarchy clear
- [ ] Colors harmonious
- [ ] Animations smooth

---

## Ready for Production

When all checks pass:
✅ Feature complete
✅ No bugs
✅ Accessible
✅ Performant
✅ Visually polished

**Ship it!** 🚀

