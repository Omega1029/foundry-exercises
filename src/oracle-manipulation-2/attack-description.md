# Oracle Manipulation Attack on Lendly Protocol

## Vulnerability Overview

Lendly is a lending protocol with a critical security flaw in its price oracle implementation. The protocol relies on Uniswap V2 pair **token balances** to determine asset prices, rather than using time-weighted average prices (TWAPs) or other manipulation-resistant oracle designs.

## Technical Explanation

The vulnerability stems from Lendly directly checking the current token balances in the DAI/WETH Uniswap V2 pair to calculate exchange rates. When these balances are manipulated through a flash swap, the protocol's price calculation becomes severely distorted, allowing an attacker to:

1. Make assets appear significantly more valuable than they actually are
2. Borrow excessive amounts of tokens with minimal collateral
3. Drain the protocol's reserves without possibility of repayment

### Vulnerable Code

The key vulnerability is in the `isSafeDebt()` function of the Lendly contract:

```solidity
function isSafeDebt(address _token, address _user) public view returns (bool) {
    uint reserve0 = IERC20(token0).balanceOf(pair);
    uint reserve1 = IERC20(token1).balanceOf(pair);
    uint collateral; // user's collateral

    if (_token == token0) {
        collateral = (deposited[token1][_user] * reserve0) / reserve1;
    } else {
        collateral = (deposited[token0][_user] * reserve1) / reserve0;
    }

    uint allowance = (collateral * 2) / 3; // 66% LTV (Loan To Value)
    return allowance >= debt[_token][_user];
}
```

This implementation directly queries the current balances of tokens in the Uniswap pair, making it vulnerable to flash loan manipulation.

## Attack Execution Steps

1. **Flash Swap DAI**: Execute a flash swap to temporarily remove all DAI from the Uniswap pair (minus 1 wei to prevent revert)
   - This artificially makes DAI appear extremely scarce and valuable

2. **Deposit Minimal Collateral**: During the callback function execution:
   - Deposit 1 wei of DAI into Lendly as collateral
   - Since DAI now appears extremely valuable (due to only 1 wei remaining in the Uniswap pair), this minimal deposit enables borrowing a disproportionate amount of WETH

3. **Borrow Maximum WETH**: Borrow all available WETH from Lendly
   - The protocol calculates collateralization based on the manipulated price
   - This allows borrowing far more WETH than would normally be possible with 1 wei of DAI

4. **Complete First Flash Swap**: Return the flash-swapped DAI (minus the 1 wei deposited) and pay the required fee

5. **Flash Swap WETH**: Execute a second flash swap to temporarily remove all WETH from the Uniswap pair (minus 1 wei)
   - This now makes WETH appear extremely scarce and valuable

6. **Repeat Process with WETH**: During the callback:
   - Deposit 1 wei of WETH into Lendly
   - Borrow all available DAI due to the now manipulated WETH price
   - Return the flash-swapped WETH (minus 1 wei) and pay the fee

7. **Extract Stolen Funds**: Once both flash swaps are complete, withdraw all stolen funds to the attacker's address

## Mitigation Strategies

To prevent this type of oracle manipulation:

1. Use time-weighted average prices (TWAPs) instead of spot balances
2. Implement multiple oracle sources and use median/mean values
3. Add price deviation limits between oracle updates
4. Consider using Chainlink or other manipulation-resistant oracle solutions
5. Implement borrowing limits regardless of collateral value

