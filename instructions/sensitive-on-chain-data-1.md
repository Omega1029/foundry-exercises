# Sensitive On Chain Data: Exercise 1 - Mastering CAST

## Intro
In this exercise you will learn how to work with `cast` tool.

```
For the next tasks, use this Binance RPC url:
https://rpc.ankr.com/bsc

Important: Use ONLY "cast" CLI to solve the following exercises, in your answer provide the command that you used. 
```

## Useful Links
[Cast Overview](https://book.getfoundry.sh/cast/)

[Cast Commands](https://book.getfoundry.sh/reference/cast/)

<div style="page-break-after: always;"></div>

## Tasks

### Task 1 - Retreiving General Information

1. Retreive the chainID.
```
cast chain-id --rpc-url $RPC_URL_2
56

```

2. Retreive the last validated block number.
```
cast block-number --rpc-url $RPC_URL_2
67730257
```

### Task 2 - Retreiving Transaction and Block Information
1. Get the transaction info for this tx hash `0x3f6da406747a55797a7f84173cbb243f4fd929d57326fdcfcf8d7ca55b75fe99`.
```
 cast tx 0x3f6da406747a55797a7f84173cbb243f4fd929d57326fdcfcf8d7ca55b75fe99  -r $RPC_URL_2
 ```



2. Get the block timestamp and the miner address who validated the block of the transaction from the previous question.
```
cast block 25263862 --rpc-url $RPC_URL_2
miner                0x2465176C461AfB316ebc773C61fAEe85A6515DAA
timestamp            1675173198
```
3. For the same transaction, get the transaction input data and contract address that was called.

```
cast tx 0x3f6da406747a55797a7f84173cbb243f4fd929d57326fdcfcf8d7ca55b75fe99  -r $RPC_URL_2

input                0x88303dbd000000000000000000000000000000000000000000000000000000000000031c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000010974d
to                   0x5aF6D33DE2ccEC94efb1bDF8f92Bd58085432d2c
```

### Task 3 - Transaction Analysis
1. Using the data that you got from the previous question, find the function name and parameters types that was called.
```
cast 4 88303dbd

sighash  88303dbd: buyTickets(uint256,uint32[])

```

2. Decode the input data.
```
cast 4c 0x88303dbd000000000000000000000000000000000000000000000000000000000000031c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000010974d

1) "buyTickets(uint256,uint32[])"
796
[1087309 [1.087e6]]

cast cdd "buyTickets(uint256,uint32[])" 0x88303dbd000000000000000000000000000000000000000000000000000000000000031c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000010974d
```

### Task 4 - Smart Contract Storage Analysis
1. Get the previous task's smart contract's bytecodes.
```
cast code 0x5aF6D33DE2ccEC94efb1bDF8f92Bd58085432d2c -r $RPC_URL_2
```

2. Get the contract storage slots 0, 1, and 2.
```
cast storage 0x5aF6D33DE2ccEC94efb1bDF8f92Bd58085432d2c 0 -r $RPC_URL_2
cast storage 0x5aF6D33DE2ccEC94efb1bDF8f92Bd58085432d2c 1 -r $RPC_URL_2
cast storage 0x5aF6D33DE2ccEC94efb1bDF8f92Bd58085432d2c 2 -r $RPC_URL_2
```

1. Get the smart contract source-code [FROM HERE](https://bscscan.com/address/0x5aF6D33DE2ccEC94efb1bDF8f92Bd58085432d2c#code), and copy it to a new file in VSCODE.

Explain which are the state variables that match storage values that you found in the previous question?
