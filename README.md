# SCH Exercises Part 2 - Foundry Version

This repository contains the **Foundry version** of the Smart Contract Hacking Course exercises (Part 2).

Perfect for students who want to master Foundry or prefer it over Hardhat & JavaScript! 🚀

> 💡 **Note**: This is the `main` branch with solutions. For the challenge version, check out the [solutions branch](https://github.com/johnny-sch-course/foundry-sch-exercises-part-2/tree/solutions).
> 
> **Recommendation**: Try solving them yourself before checking the solutions!

## ⚠️ Important Notice

Some exercises require **Hardhat** due to Forge limitations:
- 🚫 No transaction access (needed for front-running scenarios)
- 🚫 `selfdestruct` opcode doesn't behave as expected

## 📋 Requirements

1. [Install Foundry](https://book.getfoundry.sh/getting-started/installation)
2. [Install Node.js](https://nodejs.org/en/download/package-manager) (required for Hardhat exercises)

## ⚡ Quick Setup

```bash
# Clone
git clone <repository-url>

# Build Foundry project
forge build

# Install Node dependencies
npm install
```

## 📁 Repository Structure

```
├── src/            # Vulnerable smart contracts
├── test/           # Test files (where you implement your exploits)
├── lib/            # Foundry dependencies
├── instructions/   # Detailed exercise instructions
└── foundry.toml    # Foundry configuration
```

## Testing with Forge

### Basic Commands

```bash
# Run all tests
forge test

# Run specific contract tests
forge test --match-contract [ContractName]

# Run specific test function
forge test --match-test [testName]
```

## Hardhat Exercises

### Required Commands

```bash
# Compile contracts
npx hardhat compile

# Run tests with traces
npx hardhat test --vvvv test/[exercise]/tests.ts

# Example
npx hardhat test test/frontrunning-1/tests.ts
```

### Hardhat-Only Exercises

- `call-attacks-4`
- `frontrunning-1`
- `frontrunning-2` 
- `frontrunning-3`
- `optimizer-vaults-1`

## How to Solve Exercises

1. Navigate to the test file: `test/[exercise-name]/`
2. Find the exploit function (`testAttack`, `testExploit`, etc.)
3. Implement your solution under:
   ```solidity
   /** CODE YOUR SOLUTION HERE */
   ```

### Development Exercises

Some exercises require implementing both contract functionality AND tests:
- `dex-1`
- `dex-2` 
- `money-markets-1`

## Getting Started

1. Choose an exercise from the `test/` directory
2. Read the instructions in `instructions/[exercise-name]/`
3. Implement your exploit in the test file
4. Run the test to verify your solution

---

**Good luck with your studies!**