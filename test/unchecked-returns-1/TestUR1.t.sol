// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "forge-std/console.sol";
import "../../src/unchecked-returns-1/DonationMaster.sol";
import "../../src/unchecked-returns-1/MultiSigSafe.sol";

// Mock contract that can't receive ETH (Adde for the solution)
contract NonReceivingContract {
    constructor() {}
}

contract TestUR1 is Test {
    
    uint256 constant ONE_ETH = 1 ether;
    uint256 constant HUNDRED_ETH = 100 ether;
    uint256 constant THOUSAND_ETH = 1000 ether;

    address deployer = makeAddr("deployer");
    address user1 = makeAddr("user1");
    address user2 = makeAddr("user2");
    address user3 = makeAddr("user3");

    DonationMaster donationMaster;
    MultiSigSafe multiSig;

    function setUp() public {
        /* SETUP EXERCISE - DON'T CHANGE ANYTHING HERE */

        vm.deal(deployer, 10_000 ether);
        vm.startPrank(deployer);
        donationMaster = new DonationMaster();
        address[] memory signers = new address[](3);
        signers[0] = user1;
        signers[1] = user2;
        signers[2] = user3;
        multiSig = new MultiSigSafe(signers, 2);
    }

    function testsDonation() public {
        /* SETUP EXERCISE - DON'T CHANGE ANYTHING HERE */

        // New donation works
        donationMaster.newDonation(address(multiSig), HUNDRED_ETH);
        uint256 donationId = donationMaster.donationsNo() - 1;

        // Donating to multisig wallet works
        donationMaster.donate{value: ONE_ETH}(donationId);

        // Validate donation details
        (uint256 id, address to, uint256 goal, uint256 donated) = donationMaster.donations(donationId);
        assertEq(id, donationId);
        assertEq(to, address(multiSig));
        assertEq(goal, uint256(HUNDRED_ETH));
        assertEq(donated, uint256(ONE_ETH));

        // Too big donation fails (goal reached)
        vm.expectRevert();
        donationMaster.donate{value: THOUSAND_ETH}(donationId);
    }

    // TODO: IMPLEMENT YOUR TESTS TO CATCH THE BUGS HERE // 

    // Note: Test is marked as expected to fail by having Fail in the name
    function testDonationToNonReceivingContract() public {
        
        
        /* CODE YOUR SOLUTION HERE */
        /* Write the correct tests here */
        NonReceivingContract nonReceiving = new NonReceivingContract();
        donationMaster.newDonation(address(nonReceiving), HUNDRED_ETH);
        uint256 balanceBefore = address(nonReceiving).balance;
        uint256 donationId = donationMaster.donationsNo() - 1;
        donationMaster.donate{value: ONE_ETH}(donationId);
        (uint256 id, address to, uint256 goal, uint256 donated) = donationMaster.donations(donationId);
        uint256 balanceAfter = address(nonReceiving).balance;
        assertEq(balanceAfter - balanceBefore, 0);
        //vm.expectRevert();

       
    }

    function testDonationMasterSecured() public {
        /* CODE YOUR SOLUTION HERE */
        /* Write the correct tests here */

        
    }

    function test_RevertWhen_MultiSigWithdrawFails() public {
        /* CODE YOUR SOLUTION HERE */
        /* Write the correct tests here */

        // Note: Test demonstrating the issue with `MultiSigSafe` contract
       
    }

    function testMultiSigSecuredSuccess() public {
        /* CODE YOUR SOLUTION HERE */
        /* Write the correct tests here */

    }

    function testMultiSigSecuredFailure() public {
        /* CODE YOUR SOLUTION HERE */
        /* Write the correct tests here */

        
       
    }
}