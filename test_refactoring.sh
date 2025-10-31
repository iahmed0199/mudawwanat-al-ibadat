#!/bin/bash

# Pre-Push Testing Script for Refactored Codebase
# Run this before pushing to main branch

set -e  # Exit on error

echo "═══════════════════════════════════════════════════════════════"
echo "  Pre-Push Testing Script - Refactored Codebase"
echo "═══════════════════════════════════════════════════════════════"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print status
print_status() {
    if [ $1 -eq 0 ]; then
        echo -e "${GREEN}✓${NC} $2"
    else
        echo -e "${RED}✗${NC} $2"
    fi
}

# Track overall status
OVERALL_STATUS=0

echo "1. Checking Flutter installation..."
if flutter --version > /dev/null 2>&1; then
    print_status 0 "Flutter is installed"
    flutter --version | head -1
else
    print_status 1 "Flutter not found"
    exit 1
fi
echo ""

echo "2. Getting dependencies..."
if flutter pub get > /dev/null 2>&1; then
    print_status 0 "Dependencies resolved"
else
    print_status 1 "Failed to get dependencies"
    OVERALL_STATUS=1
fi
echo ""

echo "3. Running static analysis..."
ANALYZE_OUTPUT=$(flutter analyze --no-fatal-infos 2>&1)
ANALYZE_EXIT=$?

if [ $ANALYZE_EXIT -eq 0 ]; then
    print_status 0 "Static analysis passed"
    # Count issues
    ERROR_COUNT=$(echo "$ANALYZE_OUTPUT" | grep -c "error •" || echo "0")
    WARNING_COUNT=$(echo "$ANALYZE_OUTPUT" | grep -c "warning •" || echo "0")
    INFO_COUNT=$(echo "$ANALYZE_OUTPUT" | grep -c "info •" || echo "0")
    
    if [ "$ERROR_COUNT" -gt 0 ]; then
        echo -e "  ${RED}Errors: $ERROR_COUNT${NC}"
        OVERALL_STATUS=1
    fi
    if [ "$WARNING_COUNT" -gt 0 ]; then
        echo -e "  ${YELLOW}Warnings: $WARNING_COUNT${NC}"
    fi
    if [ "$INFO_COUNT" -gt 0 ]; then
        echo -e "  Info: $INFO_COUNT"
    fi
else
    print_status 1 "Static analysis failed"
    echo "$ANALYZE_OUTPUT" | grep -E "(error|warning)" | head -10
    OVERALL_STATUS=1
fi
echo ""

echo "4. Checking for compilation errors (debug build)..."
# Try to build for the current platform
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    BUILD_CMD="flutter build linux --debug"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    BUILD_CMD="flutter build macos --debug"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
    BUILD_CMD="flutter build windows --debug"
else
    BUILD_CMD="flutter build apk --debug"
fi

BUILD_OUTPUT=$($BUILD_CMD 2>&1)
BUILD_EXIT=$?

if [ "$BUILD_EXIT" -eq 0 ]; then
    print_status 0 "Build successful"
else
    print_status 1 "Build failed"
    echo "$BUILD_OUTPUT" | grep -i error | head -5
    OVERALL_STATUS=1
fi
echo ""

echo "5. Checking for global singleton patterns..."
SINGLETON_CHECK=$(grep -r "=.*Repo()" lib/ --include="*.dart" 2>/dev/null | grep -v "sl<" | grep -v "injection_container" | grep -v "//" | grep -v "() =>" | wc -l || echo "0")
if [ "$SINGLETON_CHECK" -eq 0 ]; then
    print_status 0 "No global singleton patterns found (good!)"
else
    print_status 1 "Found $SINGLETON_CHECK potential global singleton patterns"
    grep -r "=.*Repo()" lib/ --include="*.dart" | grep -v "sl<" | grep -v "injection_container" | grep -v "//" | grep -v "() =>" || true
    OVERALL_STATUS=1
fi
echo ""

echo "6. Checking for old DailyDeedsRepo imports..."
OLD_REPO_IMPORTS=$(grep -r "daily_deeds_repo\.dart" lib/ --include="*.dart" 2>/dev/null | wc -l || echo "0")
if [ "$OLD_REPO_IMPORTS" -eq 0 ]; then
    print_status 0 "No old DailyDeedsRepo imports found"
else
    print_status 1 "Found $OLD_REPO_IMPORTS old DailyDeedsRepo imports"
    grep -r "daily_deeds_repo\.dart" lib/ --include="*.dart" || true
    OVERALL_STATUS=1
fi
echo ""

echo "7. Verifying DI container setup..."
if grep -q "initDependencyInjection" lib/services.dart 2>/dev/null; then
    print_status 0 "DI container initialized in services.dart"
else
    print_status 1 "DI container not found in services.dart"
    OVERALL_STATUS=1
fi
echo ""

echo "8. Checking Result pattern usage..."
RESULT_PATTERN_COUNT=$(grep -r "Result<" lib/src/features/daily_deeds --include="*.dart" 2>/dev/null | wc -l || echo "0")
if [ "$RESULT_PATTERN_COUNT" -gt 0 ]; then
    print_status 0 "Result pattern found in $RESULT_PATTERN_COUNT places"
else
    print_status 1 "Result pattern not found - may need verification"
fi
echo ""

echo "═══════════════════════════════════════════════════════════════"
if [ $OVERALL_STATUS -eq 0 ]; then
    echo -e "${GREEN}✓ All automated checks passed!${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Run manual testing from .cursor/testing-checklist.md"
    echo "2. Test critical user flows:"
    echo "   - Create/edit daily deeds"
    echo "   - View statistics"
    echo "   - Change theme/language"
    echo "   - Restart app and verify persistence"
    echo "3. If all manual tests pass, you're ready to push!"
else
    echo -e "${RED}✗ Some checks failed. Please fix issues before pushing.${NC}"
    echo ""
    echo "Review the errors above and fix them before proceeding."
fi
echo "═══════════════════════════════════════════════════════════════"

exit $OVERALL_STATUS

