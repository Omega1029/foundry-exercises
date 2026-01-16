// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

contract SelfDestruct {
    function triggerSelfDestruct() external payable {
        selfdestruct(payable(address(0)));
    }
}
