// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "forge-std/Vm.sol";
import "forge-std/console.sol";
import "../../src/flash-loans-1/Pool.sol";
import "../../src/flash-loans-1/Receiver.sol";
import "../../src/flash-loans-1/GreedyReceiver.sol";
import "./MockReceiver.sol";

contract TestFL1 is Test {
    uint256 constant POOL_BALANCE = 1000 ether;
    address deployer = makeAddr("deployer");
    address user = makeAddr("user");

    Pool pool;

    function setUp() public {
        /** SETUP EXERCISE - DON'T CHANGE ANYTHING HERE */

        vm.deal(deployer, POOL_BALANCE);
        vm.prank(deployer);
        pool = new Pool{value: POOL_BALANCE}();
    }

    function testPool() public {
        vm.deal(user, 2 ether);
        vm.startPrank(user);
        vm.expectRevert("Loan too big");
        pool.flashLoan(1_001 ether);

        MockReceiver receiver = new MockReceiver(address(pool));
        payable(address(receiver)).transfer(2 ether);
        uint256 initialPoolAmount = address(pool).balance;
        receiver.flashLoan(300_000 wei);
        assertTrue(receiver.getEthCalled(), "Pool callback must be invoked");
        assertGt(address(pool).balance, initialPoolAmount);
    }

    function testReceiver() public {
        vm.deal(user, 2 ether);
        vm.startPrank(user);

        Receiver receiver = new Receiver{value: 2 ether}(address(pool));
        uint256 initialPoolAmount = address(pool).balance;
        receiver.flashLoan(7_000 wei + 2 ether);
        assertGt(address(pool).balance, initialPoolAmount);
    }

    function testGreedyReceiver() public {
        vm.startPrank(user);
        GreedyReceiver receiver = new GreedyReceiver(address(pool));
        vm.expectRevert("Loan plus fee must be repaid");
        receiver.flashLoan(7_000 wei);
    }
}
