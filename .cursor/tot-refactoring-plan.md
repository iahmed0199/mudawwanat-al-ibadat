# Tree of Thoughts Refactoring Plan - mudawanat-al-ibadat

## Problem Statement
Refactor the entire Flutter repository to use best practices while preserving:
- Original views (presentation layer)
- Main branch structure (forked from original repo)
- Current functionality

## Current State Analysis

### Architecture Patterns Found
- ✅ Feature-based folder structure (`lib/src/features/`)
- ✅ BLoC pattern for state management
- ❌ Global singleton: `dailyDeedsRepo = DailyDeedsRepo()`
- ❌ Manual dependency injection in `app.dart`
- ❌ No repository abstractions (interfaces)
- ❌ Static methods in `LocalStorageRepo` (not testable)
- ❌ Direct database access in BLoC/Cubit
- ❌ No error handling strategy
- ❌ No use case layer
- ❌ Mixed patterns (singleton + static + manual DI)

### Tech Stack
- Flutter 3.5.1+
- BLoC 9.1.0
- Hive 2.2.3 (local storage)
- SQLite (sqflite 2.4.2)
- Flutter Localizations

---

## Phase 1: Tree of Thoughts - Solution Approaches

### Approach A: Incremental Clean Architecture Migration ⭐ **RECOMMENDED**
**Strategy**: Gradual refactoring following Clean Architecture principles

**Rationale**:
- Minimizes risk of breaking existing functionality
- Allows testing each layer incrementally
- Preserves views while refactoring backend
- Can be done feature-by-feature

**Required Changes**:
1. Add repository interfaces/abstract classes
2. Introduce dependency injection (get_it or injectable)
3. Add use case layer between BLoC and repositories
4. Implement Result/Either pattern for error handling
5. Refactor data sources to implement interfaces
6. Replace global singletons with DI

**Required Agents**: 2-3 agents
- Agent 1: Core infrastructure (DI, interfaces, error handling)
- Agent 2: Daily deeds feature refactoring
- Agent 3: Validation & testing

**Estimated Complexity**: Medium
**Quota Cost**: ~25-30 requests
**Viability**: ✅ **VIABLE**

**Pros**:
- Low risk
- Testable increments
- Maintains backward compatibility
- Industry-standard approach

**Cons**:
- Takes longer
- More intermediate states

---

### Approach B: Full Clean Architecture Overhaul
**Strategy**: Complete rewrite of data/domain layers in one go

**Rationale**:
- Clean slate approach
- No legacy code debt
- Fastest path to best practices

**Required Changes**:
- Complete domain layer (entities, use cases, repository interfaces)
- Complete data layer (repositories, data sources, mappers)
- Full DI setup
- Error handling infrastructure
- All features refactored simultaneously

**Required Agents**: 4-5 agents (parallel worktrees)
- Agent 1: Domain layer architecture
- Agent 2: Data layer implementation
- Agent 3: DI & infrastructure
- Agent 4: Feature refactoring (parallel)
- Agent 5: Integration testing

**Estimated Complexity**: High
**Quota Cost**: ~50-60 requests
**Viability**: ⚠️ **MAYBE** (Higher risk, more quota)

**Pros**:
- Complete best practices from day 1
- No technical debt
- Faster long-term

**Cons**:
- High risk of breaking functionality
- Difficult to test incrementally
- High quota cost
- May introduce bugs hard to trace

---

### Approach C: Minimal DI + Interface Pattern
**Strategy**: Add DI and interfaces without use case layer

**Rationale**:
- Lightweight refactoring
- Addresses main issues (singletons, testability)
- Keeps current BLoC → Repository pattern
- Minimal code changes

**Required Changes**:
1. Create repository interfaces
2. Add get_it for DI
3. Replace global singletons
4. Make LocalStorageRepo instance-based
5. Add basic error handling

**Required Agents**: 1-2 agents
- Agent 1: DI setup + repository interfaces
- Agent 2: Replace usages

**Estimated Complexity**: Low
**Quota Cost**: ~15-20 requests
**Viability**: ✅ **VIABLE** (Good middle ground)

**Pros**:
- Fast implementation
- Low quota cost
- Addresses main pain points
- Minimal risk

**Cons**:
- Doesn't introduce use case layer
- Still BLoC → Repository (missing domain layer)
- Less "perfect" architecture

---

### Approach D: Keep Current Structure, Add Testing Infrastructure
**Strategy**: Only add testability without architectural changes

**Rationale**:
- Minimal disruption
- Focus on testability
- Quick wins

**Required Changes**:
- Mock interfaces for testing
- DI container (minimal)
- Keep current patterns

**Required Agents**: 1 agent
**Estimated Complexity**: Low
**Quota Cost**: ~10 requests
**Viability**: ❌ **PRUNE** (Doesn't address best practices goal)

**Pros**:
- Very fast
- Low risk

**Cons**:
- Doesn't address architectural issues
- Doesn't meet "best practices" requirement
- Still has global singletons

---

## Phase 2: Selected Approach - Approach A (Incremental Clean Architecture)

### Pruned Approaches
- **Approach B**: Too risky, high quota cost, may break functionality
- **Approach D**: Doesn't meet "best practices" requirement

### Selected: Approach A
**Why**: Balanced approach that addresses best practices while maintaining stability.

---

## Phase 3: Multi-Agent Orchestration Strategy

### Agent Allocation

#### Agent 1 (Primary - Infrastructure): "Core Foundation Agent"
**Responsibilities**:
- Set up dependency injection (get_it)
- Create repository interfaces/abstract classes
- Implement Result/Either pattern for error handling
- Create base error classes
- Refactor LocalStorageRepo from static to instance-based

**Tools**: Composer, GitHub
**Success Criteria**:
- DI container initialized in `services.dart`
- All repository interfaces created
- Error handling infrastructure in place
- Unit tests pass for core utilities

**Branch**: `feature/core-infrastructure-refactor`
**Estimated Time**: 30-45 minutes
**Quota Budget**: 8-10 requests

---

#### Agent 2 (Secondary - Daily Deeds Feature): "Feature Refactoring Agent"
**Responsibilities**:
- Refactor `DailyDeedsRepo` to implement interface
- Create use cases for daily deeds operations
- Update BLoC to use use cases instead of direct repo access
- Update all usages of `dailyDeedsRepo` global instance
- Add error handling to repository methods

**Tools**: Composer, GitHub, Terminal (for testing)
**Success Criteria**:
- DailyDeedsRepo implements IDailyDeedsRepository interface
- Use cases created and tested
- BLoC uses use cases
- No global singleton references remain
- All existing functionality works

**Branch**: `feature/daily-deeds-clean-architecture`
**Dependencies**: Agent 1 must complete first
**Estimated Time**: 45-60 minutes
**Quota Budget**: 12-15 requests

---

#### Agent 3 (Validator - Testing & QA): "Validation Agent"
**Responsibilities**:
- Run existing app to verify no regressions
- Test critical user flows
- Verify error handling works
- Check that views remain unchanged
- Run linter and fix issues

**Tools**: Terminal, Browser (if UI testing needed)
**Success Criteria**:
- App compiles without errors
- Critical flows work (add/edit/view deeds)
- No visual regressions
- Linter passes
- No runtime errors

**Branch**: `feature/validation-agent`
**Dependencies**: Agent 2 must complete
**Estimated Time**: 20-30 minutes
**Quota Budget**: 5-8 requests

---

### Execution Flow

```
Sequential Execution (due to dependencies):

1. Agent 1 (Core Infrastructure)
   ↓
2. Agent 2 (Feature Refactoring) - uses Agent 1's work
   ↓
3. Agent 3 (Validation) - validates Agent 2's work
```

**Why Sequential?**
- Agent 2 depends on Agent 1's interfaces/DI setup
- Agent 3 needs Agent 2's complete refactoring to validate
- Dependencies prevent parallel execution
- Safer for quota management

---

## Phase 4: GitHub Branch Strategy

### Branch Structure
```
main (protected, original fork)
├── feature/core-infrastructure-refactor (Agent 1)
│   └── PR → main (after validation)
├── feature/daily-deeds-clean-architecture (Agent 2)
│   └── PR → main (depends on Agent 1 PR)
└── feature/validation-agent (Agent 3)
    └── PR → main (final validation)
```

### Merge Policy
- **Agent 1 PR**: Auto-merge after Agent 3 validates core infrastructure
- **Agent 2 PR**: Manual review required (major refactoring)
- **Agent 3 PR**: Not needed (validation only, no code changes)

### Protection Rules
- `main` branch protected
- Require PR reviews for Agent 2
- Run CI/CD before merge
- No force push to main

---

## Phase 5: Detailed Implementation Plan

### Step 1: Core Infrastructure (Agent 1)

#### 1.1 Add Dependency Injection
**File**: `pubspec.yaml`
```yaml
dependencies:
  get_it: ^8.0.0  # Add this
```

**File**: `lib/core/di/injection_container.dart` (NEW)
- Create service locator
- Register repositories
- Register use cases
- Register BLoC/Cubit factories

#### 1.2 Create Repository Interfaces
**Files to create**:
- `lib/src/core/repos/i_local_storage_repo.dart` (interface)
- `lib/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart` (interface)

#### 1.3 Error Handling Infrastructure
**Files to create**:
- `lib/src/core/errors/failures.dart` (base failure classes)
- `lib/src/core/utils/result.dart` (Result/Either pattern wrapper)

#### 1.4 Refactor LocalStorageRepo
**File**: `lib/src/core/repos/local_storage_repo.dart`
- Convert static methods to instance methods
- Implement interface
- Register in DI container

**Files affected**: All files using `LocalStorageRepo` static methods

---

### Step 2: Daily Deeds Feature Refactoring (Agent 2)

#### 2.1 Create Domain Layer
**Files to create**:
- `lib/src/features/daily_deeds/domain/entities/daily_deeds_entity.dart`
- `lib/src/features/daily_deeds/domain/repositories/i_daily_deeds_repository.dart`
- `lib/src/features/daily_deeds/domain/usecases/`
  - `get_daily_deeds_by_date.dart`
  - `get_daily_deeds_by_date_range.dart`
  - `insert_daily_deeds.dart`
  - `add_missing_days.dart`
  - `get_statistics.dart`

#### 2.2 Refactor Data Layer
**File**: `lib/src/features/daily_deeds/data/data_source/daily_deeds_repo.dart`
- Rename to `daily_deeds_data_source.dart` (data source, not repo)
- Make it implement `IDailyDeedsRepository`
- Add error handling (try-catch → Result pattern)
- Remove singleton pattern

**File**: `lib/src/features/daily_deeds/data/repositories/daily_deeds_repository.dart` (NEW)
- Repository implementation that uses data source
- Handles domain ↔ data mapping
- Implements repository interface

#### 2.3 Update BLoC
**File**: `lib/src/features/daily_deeds/presentation/controller/bloc/deeds_calender_bloc.dart`
- Inject use cases via constructor
- Replace `dailyDeedsRepo` calls with use case calls
- Handle Result types

#### 2.4 Update Other Cubits
**Files**:
- `deeds_summary_cubit.dart`
- `deeds_statistics_cubit.dart`
- Replace global `dailyDeedsRepo` with injected use cases

#### 2.5 Update Components
**File**: `daily_deeds_editor.dart`
- Inject use case
- Replace global repository access

---

### Step 3: Validation (Agent 3)

#### 3.1 Compilation Check
```bash
flutter analyze
flutter test
```

#### 3.2 Manual Testing Checklist
- [ ] App launches without errors
- [ ] Calendar view displays correctly
- [ ] Can add/edit daily deeds
- [ ] Statistics view works
- [ ] Summary view works
- [ ] Theme switching works
- [ ] Language switching works

#### 3.3 Code Quality
- [ ] No linter errors
- [ ] No deprecated warnings
- [ ] No unused imports
- [ ] All tests pass

---

## Phase 6: Quota Budget & Optimization

### Estimated Quota Usage

| Agent | Task | Estimated Requests | Actual (TBD) |
|-------|------|-------------------|--------------|
| Agent 1 | Core Infrastructure | 8-10 | - |
| Agent 2 | Feature Refactoring | 12-15 | - |
| Agent 3 | Validation | 5-8 | - |
| **Total** | | **25-33** | - |

### Optimization Strategies
1. **Batch operations**: Group related file edits
2. **Reuse context**: Reference previous file reads
3. **Plan mode first**: Draft plan, then execute
4. **Early validation**: Check compilation after each major step
5. **Prune early**: Stop if approach isn't working

### Contingency Plan
If quota runs low:
- Prioritize Agent 1 (foundation)
- Defer Agent 3 (can validate manually)
- Focus on critical paths only

---

## Phase 7: Success Metrics

### Code Quality Metrics
- ✅ Zero global singletons (except DI container)
- ✅ All repositories implement interfaces
- ✅ Use cases separate business logic
- ✅ Error handling via Result pattern
- ✅ 100% test coverage for use cases (future goal)

### Functional Metrics
- ✅ All existing features work
- ✅ No visual regressions
- ✅ Performance maintained or improved
- ✅ No new runtime errors

### Architecture Metrics
- ✅ Dependency injection implemented
- ✅ Clean Architecture layers respected
- ✅ Repository pattern properly implemented
- ✅ Separation of concerns improved

---

## Phase 8: Risk Mitigation

### Identified Risks

1. **Breaking Changes**
   - **Mitigation**: Incremental refactoring, test after each step
   - **Rollback**: Git branches, can revert PRs

2. **Quota Exhaustion**
   - **Mitigation**: Strict budget, monitor usage
   - **Rollback**: Complete Agent 1 first (foundation)

3. **View Layer Changes**
   - **Mitigation**: Explicit rule to preserve views
   - **Validation**: Agent 3 checks for visual regressions

4. **Complex Dependencies**
   - **Mitigation**: Sequential execution, clear dependencies
   - **Fallback**: Complete Agent 1, pause if issues

---

## Phase 9: Lessons Learned (To Be Updated)

### What Worked
- TBD (update after execution)

### What Failed
- TBD (update after execution)

### Refinements
- TBD (update after execution)

---

## Execution Checklist

Before starting:
- [x] Repository structure analyzed
- [x] Current patterns identified
- [x] ToT approaches generated
- [x] Approach selected
- [x] Agent plan created
- [x] GitHub strategy defined
- [x] Quota budget allocated
- [ ] Ready to execute Agent 1

---

**Status**: ✅ **PLAN COMPLETE - READY FOR EXECUTION**

**Next Step**: Begin Agent 1 execution (Core Infrastructure)

