// SCH Course Copyright Policy (C): DO-NOT-SHARE-WITH-ANYONE
// https://smartcontractshacking.com/#copyright-policy
pragma solidity ^0.8.13;

import "../../src/flash-loans-1/Receiver.sol";

contract MockReceiver {
    IPool pool;
    bool public getEthCalled;

    constructor(address _poolAddress) payable {
        pool = IPool(_poolAddress);
        getEthCalled = false;
    }

    function flashLoan(uint256 _amount) external {
        pool.flashLoan(_amount);
        
    }

    function getETH() external payable {
        getEthCalled = true;
        require(msg.value > 0, "Function must receive eth");
        payable(address(pool)).transfer(1 ether + 1);
    }

    receive() external payable {}
}