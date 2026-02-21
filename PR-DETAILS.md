## Overview

This PR adds two Clarity smart contracts that track developer productivity anti-patterns related to configuration format debates and formatting wars.

## Contracts Implemented

### 1. bikeshedding-time-investment-calculator.clar (310 lines)

Tracks the ratio of time developers spend debating configuration file formats (JSON, YAML, TOML) versus actually building features.

**Key Features:**
- Developer statistics tracking (debate time vs feature time)
- Project-level metrics with team size tracking
- Debate session recording with topics and timestamps
- Productivity ratio calculations
- Waste percentage analysis
- Global efficiency scoring

**Public Functions:**
- `initialize-developer`: Set up developer profile
- `record-debate-time`: Log time spent in config format debates
- `record-feature-time`: Log actual feature development time
- `create-project`: Initialize project metrics
- `record-debate-session`: Document debate details
- `resolve-debate-session`: Mark debates as resolved
- `update-project-hours`: Track project-level time investment
- `update-productivity-score`: Calculate developer efficiency

### 2. tab-vs-space-energy-expenditure-waste.clar (398 lines)

Quantifies the energy and passion spent on formatting debates (tabs vs spaces, etc.) that automated tools like Prettier can solve in seconds.

**Key Features:**
- Energy expenditure tracking per developer
- Debate intensity measurements (0-100 scale)
- Automation solution registry (Prettier, EditorConfig)
- Team metrics with Prettier adoption status
- Frustration level tracking
- Waste index calculations with awareness multipliers

**Public Functions:**
- `initialize-developer-profile`: Create developer energy profile
- `record-formatting-debate`: Log formatting war details
- `resolve-with-automation`: Mark debate solved by tooling
- `acknowledge-prettier`: Update automation awareness
- `add-automation-solution`: Register new automation tools
- `adopt-solution`: Track tool adoption
- `create-team`: Initialize team metrics
- `record-team-debate`: Track team-level debates
- `update-waste-score`: Calculate waste metrics
- `reset-frustration`: Clear frustration after adopting automation

## Technical Details

**Contract Characteristics:**
- ✅ No cross-contract calls (independent operation)
- ✅ No trait dependencies (simplified architecture)
- ✅ Clean Clarity syntax (passes `clarinet check`)
- ✅ 150+ lines each (310 and 398 lines respectively)
- ✅ Comprehensive error handling
- ✅ Read-only and public function separation

**Data Structures:**
- Maps for developer stats, project metrics, debate sessions
- Data variables for global statistics
- Counter variables for ID generation
- Boolean flags for tracking automation awareness

**Error Codes:**
- Contract 1: u100-u105 (owner, time, not found, exists, division, invalid project)
- Contract 2: u200-u205 (owner, value, not found, exists, intensity, debate closed)

## Testing

All contracts pass syntax validation:
```bash
clarinet check
✔ 2 contracts checked
```

## Philosophy

While these contracts are humorous in nature, they serve multiple purposes:
1. Demonstrate Clarity smart contract patterns
2. Highlight real productivity issues in software development
3. Promote automated tooling adoption
4. Provide blockchain-based metrics tracking examples

## Breaking Changes

None - this is the initial implementation.

## Dependencies

- Clarinet framework
- Clarity 2.0 (using `stacks-block-height`)
- No external contract dependencies
