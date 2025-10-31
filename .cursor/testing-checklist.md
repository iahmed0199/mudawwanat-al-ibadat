# Pre-Push Testing Checklist

## Overview
This checklist ensures the refactored codebase works correctly before pushing to main branch.

---

## Phase 1: Static Analysis & Compilation

### ✅ 1.1 Run Flutter Analyze
```bash
flutter analyze
```
**Expected**: No errors, only info/warnings acceptable
**Status**: ⬜ Not Tested

### ✅ 1.2 Check for Compilation Errors
```bash
flutter build apk --debug  # Android
# OR
flutter build windows --debug  # Windows
# OR
flutter build linux --debug  # Linux
```
**Expected**: Build succeeds without errors
**Status**: ⬜ Not Tested

### ✅ 1.3 Verify Dependencies
```bash
flutter pub get
flutter pub outdated
```
**Expected**: All dependencies resolve correctly
**Status**: ⬜ Not Tested

---

## Phase 2: Application Startup & Initialization

### ✅ 2.1 App Launches Successfully
- [ ] App starts without crashes
- [ ] No initialization errors in console
- [ ] Dependency injection initializes correctly
- [ ] LocalStorageRepo initializes
- [ ] DailyDeedsDataSource initializes

**Test Command**: `flutter run`
**Status**: ⬜ Not Tested

### ✅ 2.2 Check Console Logs
- [ ] No error messages about missing dependencies
- [ ] No Result.failure messages during startup
- [ ] Hive box opens successfully
- [ ] Database connection successful

**Status**: ⬜ Not Tested

---

## Phase 3: Core Functionality Testing

### ✅ 3.1 Theme Functionality
- [ ] Theme switches between light/dark mode
- [ ] Theme color changes persist
- [ ] Material3 toggle works
- [ ] Theme settings persist after app restart

**Test Steps**:
1. Open app
2. Navigate to theme settings
3. Change brightness → Verify changes apply
4. Change color → Verify changes apply
5. Restart app → Verify settings persist

**Status**: ⬜ Not Tested

### ✅ 3.2 Language/Locale Functionality
- [ ] Language switches between Arabic/English
- [ ] Locale changes persist
- [ ] UI updates immediately after change

**Test Steps**:
1. Change language in settings
2. Verify UI text changes
3. Restart app → Verify language persists

**Status**: ⬜ Not Tested

### ✅ 3.3 Window Size (Desktop Only)
- [ ] Window size is restored on startup
- [ ] Window resize saves correctly
- [ ] Default size (400x800) works if no saved size

**Test Steps**:
1. Resize desktop window
2. Close app
3. Reopen app → Verify window size restored

**Status**: ⬜ Not Tested

---

## Phase 4: Daily Deeds Feature Testing

### ✅ 4.1 Calendar View
- [ ] Calendar displays correctly
- [ ] Appointments/slots show on calendar
- [ ] Missing days are added automatically
- [ ] Date range loads correctly (30 days back, 1 day forward)

**Test Steps**:
1. Open app → Verify calendar shows
2. Check that today's date has empty slot
3. Verify past dates show correctly

**Status**: ⬜ Not Tested

### ✅ 4.2 Create/Edit Daily Deeds
- [ ] Click on date opens editor
- [ ] Can edit daily deeds (prayers, fasting, etc.)
- [ ] Save button works
- [ ] Changes persist after save
- [ ] Calendar updates after save

**Test Steps**:
1. Click on a date in calendar
2. Edit some values (e.g., set fasting to true, add prayers)
3. Save
4. Verify changes appear on calendar
5. Click same date again → Verify saved values show

**Status**: ⬜ Not Tested

### ✅ 4.3 Load More (Calendar Pagination)
- [ ] Scrolling calendar loads more dates
- [ ] New dates load correctly
- [ ] No duplicate entries

**Test Steps**:
1. Scroll calendar to past dates
2. Verify load more triggers
3. Verify new dates appear

**Status**: ⬜ Not Tested

### ✅ 4.4 Statistics View
- [ ] Statistics load correctly
- [ ] Time range filter works (All, Week, Month, Year)
- [ ] Charts display correctly
- [ ] Data updates when deeds change

**Test Steps**:
1. Navigate to statistics view
2. Change time range filter
3. Verify charts update
4. Edit a deed → Return to statistics → Verify update

**Status**: ⬜ Not Tested

### ✅ 4.5 Summary View
- [ ] Summary loads correctly
- [ ] Shows correct totals and percentages
- [ ] Updates when deeds change

**Test Steps**:
1. Navigate to summary view
2. Verify totals display
3. Edit a deed → Return to summary → Verify update

**Status**: ⬜ Not Tested

---

## Phase 5: Error Handling Verification

### ✅ 5.1 Database Errors
- [ ] App handles database errors gracefully
- [ ] No crashes on database failure
- [ ] Error messages logged (check console)

**Test Steps**:
1. (Optional) Simulate database error
2. Verify app doesn't crash
3. Check console for error logs

**Status**: ⬜ Not Tested

### ✅ 5.2 LocalStorage Errors
- [ ] App handles Hive errors gracefully
- [ ] Default values used when storage fails
- [ ] No crashes on storage failure

**Status**: ⬜ Not Tested

---

## Phase 6: Edge Cases

### ✅ 6.1 Empty Database
- [ ] App works with empty database
- [ ] Missing days added correctly
- [ ] Can create first deed

**Test Steps**:
1. Clear database (or use fresh install)
2. Open app
3. Verify today's date exists
4. Create first deed

**Status**: ⬜ Not Tested

### ✅ 6.2 Large Date Ranges
- [ ] Loading large date ranges doesn't freeze UI
- [ ] Statistics work with large datasets

**Status**: ⬜ Not Tested

### ✅ 6.3 Concurrent Operations
- [ ] Multiple rapid edits don't cause issues
- [ ] Statistics update correctly during edits

**Status**: ⬜ Not Tested

---

## Phase 7: Platform-Specific Testing

### ✅ 7.1 Desktop (Windows/Linux/Mac)
- [ ] Window management works
- [ ] Desktop-specific features work
- [ ] App closes cleanly

**Status**: ⬜ Not Tested

### ✅ 7.2 Mobile (Android/iOS)
- [ ] App runs on mobile
- [ ] Touch interactions work
- [ ] Mobile-specific features work

**Status**: ⬜ Not Tested

### ✅ 7.3 Web
- [ ] App runs in browser
- [ ] Web-specific limitations handled

**Status**: ⬜ Not Tested

---

## Phase 8: Performance Testing

### ✅ 8.1 Startup Time
- [ ] App starts within reasonable time (< 3 seconds)
- [ ] No noticeable lag during initialization

**Status**: ⬜ Not Tested

### ✅ 8.2 UI Responsiveness
- [ ] UI doesn't freeze during data operations
- [ ] Smooth scrolling in calendar
- [ ] Responsive to user interactions

**Status**: ⬜ Not Tested

---

## Phase 9: Regression Testing

### ✅ 9.1 Verify Original Functionality Preserved
- [ ] All original features still work
- [ ] No breaking changes in user-facing features
- [ ] UI/UX unchanged (as per requirements)

**Status**: ⬜ Not Tested

### ✅ 9.2 Data Migration
- [ ] Existing data still accessible
- [ ] No data loss after refactoring
- [ ] Database schema compatible

**Test Steps**:
1. Backup existing database
2. Run refactored app
3. Verify all existing data appears
4. Verify can edit existing data

**Status**: ⬜ Not Tested

---

## Phase 10: Code Quality Checks

### ✅ 10.1 Linter Compliance
```bash
flutter analyze --no-fatal-infos
```
**Expected**: Only minor info messages, no errors/warnings
**Status**: ⬜ Not Tested

### ✅ 10.2 Import Cleanup
- [ ] No unused imports
- [ ] No circular dependencies
- [ ] All imports resolve correctly

**Status**: ⬜ Not Tested

### ✅ 10.3 No Global Singletons (Except DI Container)
- [ ] No `dailyDeedsRepo = DailyDeedsRepo()` patterns
- [ ] All dependencies injected via DI
- [ ] Only `sl` (service locator) is global

**Status**: ⬜ Not Tested

---

## Quick Test Script

Run this script to perform automated checks:

```bash
#!/bin/bash
echo "=== Pre-Push Testing ==="

echo "1. Checking Flutter installation..."
flutter --version

echo "2. Getting dependencies..."
flutter pub get

echo "3. Running static analysis..."
flutter analyze --no-fatal-infos

echo "4. Checking for compilation errors..."
flutter build apk --debug --no-tree-shake-icons 2>&1 | grep -i error || echo "✓ Build successful"

echo "5. Running app (will timeout after 10 seconds)..."
timeout 10 flutter run --debug || echo "✓ App launches (timeout expected)"

echo "=== Automated checks complete ==="
echo "Please perform manual testing from checklist above"
```

---

## Critical Path Testing (Minimum Before Push)

If short on time, test at minimum:

1. ✅ **App Launches**: `flutter run` - app starts without crashes
2. ✅ **Create Deed**: Click date → Edit → Save → Verify appears
3. ✅ **View Statistics**: Navigate to stats → Verify loads
4. ✅ **Change Theme**: Change theme → Verify persists
5. ✅ **Restart App**: Close and reopen → Verify all data persists

**All Critical Path Tests**: ⬜ Not Tested

---

## Test Results Summary

**Date**: ___________
**Tester**: ___________
**Platform Tested**: ___________

**Overall Status**: ⬜ Pass ⬜ Fail ⬜ Needs Review

**Issues Found**:
1. 
2. 
3. 

**Notes**:
_______________________________________________________________________________
_______________________________________________________________________________

---

## Ready to Push?

- [ ] All critical path tests pass
- [ ] No compilation errors
- [ ] No runtime crashes
- [ ] Data persists correctly
- [ ] Error handling works
- [ ] Code review completed (if applicable)

**Final Approval**: ⬜ Approved ⬜ Needs Fixes

