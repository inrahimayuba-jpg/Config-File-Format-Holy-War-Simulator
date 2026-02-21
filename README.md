# Config File Format Holy War Simulator

A blockchain-based system that immortalizes the eternal debate over configuration file formats. This project uses Clarity smart contracts to document and analyze the productivity cost of endless JSON vs YAML vs TOML debates.

## Overview

This smart contract system tracks two critical metrics that plague modern software development:

1. **Bikeshedding Time Investment**: Measures the disproportionate amount of time spent debating configuration formats versus actually building features
2. **Tab vs Space Energy Expenditure**: Quantifies the passion and energy wasted on formatting wars that could be solved with automated tooling

## Smart Contracts

### 1. Bikeshedding Time Investment Calculator

This contract tracks the ratio of time spent debating configuration file formats compared to actual feature development. It provides:

- Time tracking for debates vs. feature work
- Historical ratio calculations
- Project-level analytics
- Developer productivity metrics

### 2. Tab vs Space Energy Expenditure Waste

This contract measures the energy spent on formatting debates that automated tools like Prettier can solve instantly. Features include:

- Debate intensity tracking
- Energy expenditure calculations
- Automation awareness metrics
- Developer frustration indices

## Project Purpose

Beyond the humor, this project serves as:

- A tongue-in-cheek reminder about productive prioritization
- A demonstration of Clarity smart contract capabilities
- An exploration of tracking soft metrics on blockchain
- A commentary on modern development culture

## Technical Stack

- **Language**: Clarity
- **Framework**: Clarinet
- **Blockchain**: Stacks
- **Testing**: Clarinet + Vitest

## Getting Started

### Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet) installed
- Node.js and npm (for testing)
- Basic understanding of Clarity and smart contracts

### Installation

```bash
# Clone the repository
git clone https://github.com/inrahimayuba-jpg/Config-File-Format-Holy-War-Simulator.git

# Navigate to project directory
cd Config-File-Format-Holy-War-Simulator

# Install dependencies
npm install

# Check contract syntax
clarinet check
```

### Running Tests

```bash
# Run all tests
npm test

# Check contract syntax
clarinet check

# Launch Clarinet console for interactive testing
clarinet console
```

## Contract Architecture

The system is designed with two independent contracts that share a common theme but operate autonomously:

- **No cross-contract calls**: Each contract operates independently
- **No trait dependencies**: Simplified architecture for clarity
- **Clear separation of concerns**: Each contract handles distinct metrics
- **Simple data structures**: Easy to understand and extend

## Usage Examples

### Track Bikeshedding Time

```clarity
;; Record time spent in config format debate
(contract-call? .bikeshedding-time-investment-calculator 
  record-debate-time u480) ;; 8 hours

;; Record time spent on actual features
(contract-call? .bikeshedding-time-investment-calculator 
  record-feature-time u60) ;; 1 hour

;; Get the ratio (should be ~8:1)
(contract-call? .bikeshedding-time-investment-calculator 
  get-productivity-ratio tx-sender)
```

### Track Formatting Wars

```clarity
;; Record energy spent on tab vs space debate
(contract-call? .tab-vs-space-energy-expenditure-waste 
  record-formatting-debate u100) ;; High intensity

;; Note that Prettier could solve it in 30 seconds
(contract-call? .tab-vs-space-energy-expenditure-waste 
  record-automation-solution u30)

;; Calculate wasted energy
(contract-call? .tab-vs-space-energy-expenditure-waste 
  calculate-waste-index tx-sender)
```

## Contributing

Contributions are welcome! Whether you want to:

- Add new metrics for developer productivity anti-patterns
- Improve contract efficiency
- Add more comprehensive tests
- Enhance documentation

Please feel free to open issues or submit pull requests.

## Philosophy

This project embodies the idea that sometimes the best way to address a problem is to shine a light on it through humor and technology. By creating immutable records of bikeshedding and formatting wars, we hope to encourage developers to:

1. Focus on building valuable features
2. Embrace automated tooling
3. Save debates for truly important architectural decisions
4. Remember that .prettierrc exists for a reason

## License

MIT License - Feel free to use this code to remind your team about productive prioritization!

## Acknowledgments

- Inspired by countless hours wasted in configuration format debates
- Dedicated to all the .editorconfig files that went ignored
- In memory of every "tabs vs spaces" Slack thread

## Contact

For questions, suggestions, or to share your own bikeshedding stories:

- GitHub: [@inrahimayuba-jpg](https://github.com/inrahimayuba-jpg)
- Issues: [Project Issues](https://github.com/inrahimayuba-jpg/Config-File-Format-Holy-War-Simulator/issues)

---

*Remember: The best config format is the one you're not arguing about.*
