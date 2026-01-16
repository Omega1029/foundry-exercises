// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

// Interface for the SecredDoor contract.
// Part of the solution.
interface ISecretDoor {
    function isLocked() external view returns (bool);
    function unlockDoor(bytes32) external returns (bool);
}

contract TestSOCD2 is Test {
    address constant SECRET_DOOR = address(0xc91b821cA4aC271b6f21e6df21cCd40d4Aa6B806);
    address muggle = makeAddr("muggle");

    ISecretDoor secretDoor;

    function setUp() public {
        /** SETUP EXERCISE - DON'T CHANGE ANYTHING HERE */
        
        // Fork Sepolia Testnet at block 7483527
        vm.createSelectFork("https://sepolia.drpc.org", 7483527);

        secretDoor = ISecretDoor(SECRET_DOOR);

        assertTrue(secretDoor.isLocked());
    }

    function testContract() public {
        /** CODE YOUR SOLUTION HERE */
        /*
cast storage 0xc91b821ca4ac271b6f21e6df21ccd40d4aa6b806 0 -r $RPC_URL_2 
0x0000000000000000000000009cc6d4d0d1aac085ff54f254d206d9890f60338c
 cast storage 0xc91b821ca4ac271b6f21e6df21ccd40d4aa6b806 1 -r $RPC_URL_2 
0x0000000000000000000000000000000000000000000000000000000000000001
 cast storage 0xc91b821ca4ac271b6f21e6df21ccd40d4aa6b806 2 -r $RPC_URL_2 
0x0000000000000000000000000000000000000000000000000000000000000701
 cast storage 0xc91b821ca4ac271b6f21e6df21ccd40d4aa6b806 3 -r $RPC_URL_2 
0x566f6c64656d6f72740000000000000000000000000000000000000000000000
 cast storage 0xc91b821ca4ac271b6f21e6df21ccd40d4aa6b806 4 -r $RPC_URL_2 
0x416c3068306d3072610000000000000000000000000000000000000000000000
cast storage 0xc91b821ca4ac271b6f21e6df21ccd40d4aa6b806 5 -r $RPC_URL_2 
0x0000000000000000000000000000000000000000000000000000000000000000
*/
        secretDoor.unlockDoor(0x416c3068306d3072610000000000000000000000000000000000000000000000);

        /** SUCCESS CONDITIONS */
        assertFalse(secretDoor.isLocked());
    }
}