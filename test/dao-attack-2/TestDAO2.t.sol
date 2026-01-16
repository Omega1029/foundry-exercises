// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../../src/dao-attack-2/TheGridDAO.sol";
import "../../src/dao-attack-2/TheGridTreasury.sol";

contract TestDAO2 is Test {
    
    // Governance Tokens
    uint256 constant DEPLOYER_TOKENS = 1500 ether;
    uint256 constant DAO_MEMBER_TOKENS = 1000 ether;
    uint256 constant ATTACKER_TOKENS = 10 ether;
    uint256 constant ATTACKER_BALANCE = 10 ether;

    // ETH Balances
    uint256 constant ETH_IN_TREASURY = 1000 ether; // 1000 ETH in revenue
    
    // Proposals
    uint256 constant FIRST_PROPOSAL_AMOUNT = 0.1 ether;
    uint256 constant SECOND_PROPOSAL_AMOUNT = 1 ether;

    address deployer = makeAddr("deployer");
    address daoMember1 = makeAddr("daoMember1");
    address daoMember2 = makeAddr("daoMember2");
    address attacker = makeAddr("attacker");
    address user = makeAddr("user");

    TheGridDAO dao;
    TheGridTreasury treasury;

    uint256 attackerInitialETHBalance;
    uint256 treasuryBalanceAfterFirstProposal;
    
    function setUp() public {
        // Give attacker some ETH
        vm.deal(attacker, ATTACKER_BALANCE);
        attackerInitialETHBalance = attacker.balance;

        // Deploy and Setup Contracts
        vm.startPrank(deployer);
        dao = new TheGridDAO();
        treasury = new TheGridTreasury(address(dao));
        dao.setTreasury(address(treasury));

        // ETH to Treasury
        vm.deal(address(treasury), ETH_IN_TREASURY);
        assertEq(address(treasury).balance, ETH_IN_TREASURY);

        // Mint tokens
        dao.mint(deployer, DEPLOYER_TOKENS);
        dao.mint(daoMember1, DAO_MEMBER_TOKENS);
        dao.mint(daoMember2, DAO_MEMBER_TOKENS);
        dao.mint(attacker, ATTACKER_TOKENS);
        vm.stopPrank();
        
        // Setup governance state
        
        // Depoyer proposes 2 proposals
        vm.startPrank(deployer);
        dao.propose(deployer, FIRST_PROPOSAL_AMOUNT);
        dao.propose(deployer, SECOND_PROPOSAL_AMOUNT);
        vm.stopPrank();

        // DAO Members vote
        vm.startPrank(daoMember1);
        dao.vote(1, true);
        dao.vote(2, false);
        vm.stopPrank();
        
        vm.startPrank(daoMember2);
        dao.vote(2, false);
        vm.stopPrank();

        // Advance time 1 day so proposals can be executed
        vm.warp(block.timestamp + 86400); // seconds in a day

        // Execute proposals
        vm.startPrank(deployer);
        dao.execute(1);
        treasuryBalanceAfterFirstProposal = ETH_IN_TREASURY - FIRST_PROPOSAL_AMOUNT;
        dao.execute(2);
        vm.stopPrank();

        // Create a proposal to send all treasury balance to Attacker
        vm.startPrank(attacker);
        dao.propose(attacker, treasuryBalanceAfterFirstProposal);
        vm.stopPrank();
    }
    
    function testExploit() public {
        /** CODE YOUR EXPLOIT HERE */
        

        /** SUCCESS CONDITIONS */
        // Other DAO Members vote "no" on the attacker's proposal
        vm.startPrank(deployer);
        dao.vote(3, false);
        vm.stopPrank();
        
        vm.startPrank(daoMember1);
        dao.vote(3, false);
        vm.stopPrank();
        
        vm.startPrank(daoMember2);
        dao.vote(3, false);
        vm.stopPrank();

        // Fast forward EVM 1 day so proposal can be executed
        vm.warp(block.timestamp + 86400); // seconds in a day

        // Attacker is trying to execute proposal
        vm.startPrank(attacker);
        dao.execute(3);
        vm.stopPrank();

        // No ETH left in treasury
        assertEq(address(treasury).balance, 0);

        // Attacker stole all ETH from the treasury
        assertGt(address(attacker).balance, attackerInitialETHBalance + treasuryBalanceAfterFirstProposal - 20 ether);
    }
}