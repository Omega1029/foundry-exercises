// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "forge-std/console.sol";
import "../../src/optimizer-vaults-1/OptimizerVault.sol";
import "../../src/optimizer-vaults-1/OptimizerStrategy.sol";
import "../../src/optimizer-vaults-1/YieldContract.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

/**
 * @title TestOV1 - Foundry Optimizer Vault Attack Demo
 * @notice This test demonstrates a simplified version of the share price manipulation attack
 * @dev This approach simulates the transaction ordering that would happen in a real attack
 */
contract TestOV1 is Test {
    IERC20 usdc;
    YieldContract yieldContract;
    OptimizerStrategy strategy;
    OptimizerVault vault;
    
    address deployer;
    address attacker;
    address bob;
    
    // Real USDC address on mainnet
    address constant USDC_ADDRESS = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48;
    // Whale with lots of USDC
    address constant WHALE_ADDRESS = 0xF977814e90dA44bFA03b6295A0616a897441aceC;
    
    uint256 constant ATTACKER_USDC_BALANCE = 100_000 * 1e6 + 1; // 100,000 USDC + 1 wei
    uint256 constant BOB_USDC_BALANCE = 200_000 * 1e6; // 200,000 USDC
    
    function setUp() public {
        // Fork mainnet
        vm.createSelectFork("mainnet");
        
        // Set up accounts
        deployer = makeAddr("deployer");
        attacker = makeAddr("attacker");
        bob = makeAddr("bob");
        
        // Fund accounts with ETH
        vm.deal(deployer, 10 ether);
        vm.deal(attacker, 1 ether);
        vm.deal(bob, 1 ether);
        vm.deal(WHALE_ADDRESS, 1 ether);
        
        // Get USDC contract
        usdc = IERC20(USDC_ADDRESS);
        
        // Deploy vault contracts
        vm.startPrank(deployer);
        yieldContract = new YieldContract(USDC_ADDRESS);
        strategy = new OptimizerStrategy(address(yieldContract));
        vault = new OptimizerVault(IOptimizerStrategy(address(strategy)), "VAULT", "VLT");
        
        // Setup contracts
        strategy.setVault(address(vault));
        vm.stopPrank();
        
        // Transfer USDC from whale to attacker and bob
        vm.startPrank(WHALE_ADDRESS);
        usdc.transfer(attacker, ATTACKER_USDC_BALANCE);
        usdc.transfer(bob, BOB_USDC_BALANCE);
        vm.stopPrank();
        
        vm.prank(bob);
        usdc.approve(address(vault), type(uint256).max);
    }
    
    function testVaultAttackConcept() public {
        /** CODE YOUR SOLUTION HERE */

    }
} 