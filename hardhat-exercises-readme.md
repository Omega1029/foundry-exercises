# Hardhat Exercises - Technical Explanations

## Why Some Exercises Require Hardhat Instead of Foundry

### `call-attacks-4`: Selfdestruct Behavior

The core issue is that Foundry's EVM implementation doesn't properly simulate `selfdestruct()`:
- In real Ethereum, `selfdestruct()` removes contract code from blockchain state, rendering proxy contracts non-functional
- In Foundry, code remains accessible after `selfdestruct()`, allowing proxies to continue functioning
- This prevents demonstrating how an attacker could freeze funds by destroying implementation contracts

Hardhat correctly simulates this behavior, showing how proxies become non-functional when their implementation is destroyed.

### Other Hardhat-Required Exercises

#### Frontrunning Exercises (`frontrunning-1`, `frontrunning-2`, `frontrunning-3`)

These exercises require precise control over transaction ordering and mempool simulation that's more straightforward in Hardhat:

- In the frontrunning exercises, we need to:
  1. Submit a user's transaction to the mempool without mining it
  2. Extract the exact transaction data from the pending transaction
  3. Create an attacker transaction with identical calldata but higher gas price
  4. Ensure the attacker's transaction is processed before the user's transaction
  5. Mine the block with the transactions in the correct order

Hardhat provides direct access to the mempool through its JavaScript API:
```javascript
// Get pending transactions from mempool
const pendingBlock = await ethers.provider.send("eth_getBlockByNumber", ["pending", true]);

// Find specific transactions in the mempool
const userTx = pendingBlock.transactions.find(tx => tx.to.toLowerCase() === targetContract.toLowerCase());

// Create new transaction with same data but higher gas price
await attacker.sendTransaction({
  to: userTx.to,
  data: userTx.input,
  gasPrice: BigNumber.from(userTx.gasPrice).add(1).toHexString()
});

// Mine transactions to finalize the attack
await provider.send('evm_mine', []);
```

While Foundry's VM cheatcodes (`vm.txGasPrice()`, `vm.fee()`) can manipulate gas prices and set transaction ordering rules, it lacks direct mempool access capabilities. We've created Foundry test files for each frontrunning exercise that demonstrate the concept, but they cannot fully replicate the real attack flow:

- In `frontrunning-1` (FindMe.sol), we simulate frontrunning by capturing transaction calldata and submitting it with a higher gas price.
- In `frontrunning-2` (Referrals.sol), we simulate how an attacker can steal a user's referral code by frontrunning their transaction.
- In `frontrunning-3` (Chocolate.sol), we simulate a sandwich attack where an attacker buys tokens before a large swap, then sells after, profiting from the price movement.

For the complete attack flows with true mempool access, refer to the Hardhat test files (`tests.ts`) in each folder.

#### Optimizer Vaults Exercise (`optimizer-vaults-1`)

This exercise originally relied on Hardhat's specific transaction handling capabilities:

- Simulating complex contract interactions with precise timing controls
- Using Hardhat's JavaScript API for dynamic transaction creation and manipulation
- Taking advantage of Hardhat's ability to manage multiple transactions in sequence with precise state control

The core vulnerability involves a share price manipulation attack where an attacker:
1. Deposits a minimal amount to become a shareholder
2. Directly transfers tokens to the vault (bypassing the deposit function)
3. Waits for a large deposit from another user
4. Withdraws their shares at an inflated value

We've successfully implemented a similar demo test in Foundry using a mainnet fork approach. The test in `test/optimizer-vaults-1/TestOV1.t.sol` demonstrates the same attack vector by:

1. Creating a mainnet fork to access real USDC
2. Using a whale account to fund the attacker and victim
3. Deploying the vault contracts and executing the attack in the correct sequence
4. Verifying that the attacker profits significantly at the expense of the victim