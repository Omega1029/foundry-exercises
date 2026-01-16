// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;
import "./GreedyReceiver.sol";

/**
 * @title Receiver
 * @author JohnnyTime (https://smartcontractshacking.com)
 */
contract Receiver {
    IPool pool;
    uint256 amount;

    constructor(address _poolAddress) payable {
        pool = IPool(_poolAddress);
    }

    // TODO: Implement Receiver logic (Receiving a loan and paying it back)
    receive() external payable{
    }

    // TODO: Complete this function
    function flashLoan(uint256 _amount) external {
        pool.flashLoan(_amount);   
    }

    // TODO: Complete getETH() payable function
    function getETH() external payable {
        (bool sent, ) = msg.sender.call{value: msg.value + 1 wei}("");
        require(sent, "failed to send ETH");

        
    }
}
