
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Receiver {
    uint256 public totalReceived;

    // Receive ETH through a normal function
    function deposit() public payable {
        totalReceived += msg.value;
    }

    // Automatically executes when ETH arrives with empty calldata
    receive() external payable {
        totalReceived += msg.value;
    }
}
