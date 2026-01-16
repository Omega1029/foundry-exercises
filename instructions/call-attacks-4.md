# Call Attacks 4

> **Note:** This exercise works best with Hardhat due to how `selfdestruct()` is simulated. Both Foundry and Hardhat tests are available in this repository. Please refer to the `hardhat-exercises-readme.md` file for more details on why this exercise requires Hardhat.

The Crypto Keepers team resolved the bug in the contract and deployed a new version. 

Following the branding damage caused by the previous hack, the team rebranded the project with a new name, BlockSafe.

However, there are still some flaws...

Can you find a vulnerability that destroys ALL wallets and freezes all funds?

## Accounts
* 0 - Deployer
* 1 - User 1
* 2 - User 2
* 3 - User 3
* 4 - Attacker (You)

## Tasks

### Task 1
Freeze completely all the functionality of all the deployed wallets (including complete funds freezing).