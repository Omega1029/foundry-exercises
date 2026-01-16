// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "forge-std/Vm.sol";
import "forge-std/console.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "../../src/flash-loans-2/FlashLoan.sol";
import "../../src/interfaces/ILendingPool.sol";

contract TestFL2 is Test {
    address constant USDC_TOKEN = address(0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48);
    address constant AAVE_POOL = address(0x7d2768dE32b0b80b7a3454c06BdAc94A69DDc7A9);
    address constant USDC_WHALE = address(0x8e5dEdeAEb2EC54d0508973a0Fccd1754586974A);
    // $100M USDC
    uint256 constant BORROW_AMOUNT = 100_000_000 * 10**6;
    // Aave fee is 0.09% of the amount borrowed
    uint256 constant AAVE_FEE = 90_000 * 10**6;

    IERC20 usdc = IERC20(USDC_TOKEN);
    address deployer = makeAddr("deployer");
    
    FlashLoan flashLoan;

    function setUp() public {
        /** SETUP EXERCISE - DON'T CHANGE ANYTHING HERE */
        
        // Fork mainnet block 15969633
        vm.createSelectFork("https://eth.drpc.org", 15969633);

        flashLoan = new FlashLoan(AAVE_POOL);
        vm.prank(USDC_WHALE);
        usdc.transfer(address(flashLoan), AAVE_FEE);
    }

    function testFlashLoan() public {
        vm.prank(deployer);
        flashLoan.getFlashLoan(USDC_TOKEN, BORROW_AMOUNT);
    }
}
