# Quick Testing Guide - Before Pushing to Main

## 🚀 Quick Start: Automated Testing

Run the automated test script:

```bash
./test_refactoring.sh
```

This checks:
- ✅ Flutter installation
- ✅ Dependencies resolution
- ✅ Static analysis (linting)
- ✅ Compilation errors
- ✅ Global singleton patterns (should be none)
- ✅ Old repository imports (should be none)
- ✅ DI container setup
- ✅ Result pattern usage

**Status**: All automated checks passed! ✓

---

## 🧪 Manual Testing (Required)

### Critical Path Testing (5-10 minutes)

These are the **minimum** tests before pushing:

#### 1. **App Launch** (30 seconds)
```bash
flutter run
```
**Verify**:
- [ ] App starts without crashes
- [ ] No error messages in console
- [ ] Calendar view displays

#### 2. **Create/Edit Daily Deed** (2 minutes)
**Steps**:
1. Click on today's date in calendar
2. Edit some values (e.g., enable fasting, add prayer counts)
3. Click Save
4. Verify changes appear on calendar immediately

**Verify**:
- [ ] Editor opens correctly
- [ ] Can edit values
- [ ] Save works
- [ ] Calendar updates after save

#### 3. **View Statistics** (1 minute)
**Steps**:
1. Navigate to Statistics tab
2. Change time range filter (All/Week/Month/Year)
3. Verify charts update

**Verify**:
- [ ] Statistics load without errors
- [ ] Charts display correctly
- [ ] Time range filter works

#### 4. **Change Theme** (1 minute)
**Steps**:
1. Navigate to Theme settings
2. Change brightness (light/dark)
3. Change color
4. Close and reopen app

**Verify**:
- [ ] Theme changes apply immediately
- [ ] Settings persist after restart

#### 5. **Data Persistence** (2 minutes)
**Steps**:
1. Create/edit a daily deed
2. Close app completely
3. Reopen app
4. Verify deed still exists

**Verify**:
- [ ] Data persists after app restart
- [ ] No data loss

---

## 📋 Comprehensive Testing

For thorough testing, see `.cursor/testing-checklist.md` which includes:
- All feature testing scenarios
- Edge cases
- Error handling verification
- Performance testing
- Platform-specific testing

---

## 🔍 Quick Verification Commands

### Check for compilation errors:
```bash
flutter analyze
```

### Check for old patterns:
```bash
# Check for global singletons (should return empty)
grep -r "dailyDeedsRepo\s*=" lib/ --include="*.dart"

# Check for old imports (should return empty)
grep -r "daily_deeds_repo\.dart" lib/ --include="*.dart"
```

### Build test (Linux):
```bash
flutter build linux --debug
```

### Build test (Windows):
```bash
flutter build windows --debug
```

### Build test (Android):
```bash
flutter build apk --debug
```

---

## ✅ Pre-Push Checklist

Before pushing to main, ensure:

- [ ] Automated test script passes (`./test_refactoring.sh`)
- [ ] App launches without crashes
- [ ] Can create/edit daily deeds
- [ ] Statistics view works
- [ ] Theme changes persist
- [ ] Data persists after restart
- [ ] No console errors during normal usage
- [ ] Code compiles without errors (`flutter analyze`)

---

## 🐛 If Issues Found

1. **Compilation Errors**: Fix immediately, don't push
2. **Runtime Crashes**: Debug and fix before pushing
3. **Data Loss**: Critical - investigate immediately
4. **UI Issues**: Document and fix if blocking

---

## 📝 Testing Summary Template

```
Date: ___________
Tester: ___________
Platform: ___________

Automated Tests: ✅ Pass / ❌ Fail
Manual Tests: ✅ Pass / ❌ Fail

Issues Found:
1. 
2. 

Ready to Push: ✅ Yes / ❌ No
```

---

## 🎯 Quick Test Command Sequence

```bash
# 1. Run automated checks
./test_refactoring.sh

# 2. Run static analysis
flutter analyze

# 3. Launch app for manual testing
flutter run

# 4. If all pass, you're ready!
```

---

**Remember**: The automated script is a good first check, but manual testing is essential to verify user-facing functionality works correctly!

