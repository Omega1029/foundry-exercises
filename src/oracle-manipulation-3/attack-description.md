# This document explains how the oracle-manipulation-3 attack works


## Premise
This attack is a continuation from oracle-manipulation-2 exercise.
Lendly has updated from using balances to checking reserves in the uniswap pair.
Thus, prefenting it from being easily exploited by just doing simple flash swaps on the pair.
It is now named LendLand.

The fact that LendLand now uses uniswap pair as an oracle is still an issue, because the price can be
manipulated in the oracle and the protocol would never find out. This is what this exercise does.

## Overview
To execute the attack we would need to provide liquidity from outside. This is where the AAVE V2 pool comes.
The attacker uses flash swap from AAVE to temporarily change the price in the uniswap V2 pair (used as oracle).
Once the price is manipulated, as in the previous exercise, the attacker can borrow huge amount of funds
against a small deposit. Then, the pair swap is reversed, aave fees are paid and attacker is left with the 
borrowed funds from LendLand. 

## Steps

1. Flash loan DAI from AAVE
2. Swap the DAI for WETH in uniswap
  - Use router to determine how much you can swap
  - This makes 
3. Deposit small collateral of WETH in LendLand
4. Borrow DAI from LendLand against that collateral
5. Return swap WETH for DAI 
6. Return flash loan - approve AAVE pool to spend loaned amount + fee

Now repeat same steps but for WETH.

## Improvements
- Calculations could be optimised
- AAVE callback could be made more generic
