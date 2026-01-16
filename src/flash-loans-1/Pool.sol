// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

interface IReceiver {
    function getETH() external payable;
}

/**
 * @title Pool
 * @author JohnnyTime (https://smartcontractshacking.com)
 */
contract Pool{

    IReceiver receiver;
    constructor() payable {}

    // TODO: Complete this function
    function flashLoan(uint256 amount) external {
        uint256 totalSupply = address(this).balance;
        require(totalSupply >= amount, "Loan too big");
        uint256 balanceBefore = address(this).balance;
        IReceiver(msg.sender).getETH{value: amount}();
        // Send ETH to the receiver


        uint256 balanceAfter = address(this).balance;
        require(balanceAfter >= balanceBefore, "Loan plus fee must be repaid");
    }

    receive() external payable {
    }

        
    
}
