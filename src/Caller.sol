
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Caller {
    // Allow Caller to receive ETH
    receive() external payable {}

    // Method 1: Send ETH with empty calldata
    function addEth(
        address payable receiver,
        uint256 amount
    ) public {
        require(
            address(this).balance >= amount,
            "Insufficient balance"
        );

        (bool success, ) = receiver.call{value: amount}("");

        require(success, "Transfer failed");
    }

    // Method 2: Call Receiver's deposit() function
    function callDeposit(
        address payable receiver,
        uint256 amount
    ) public {
        require(
            address(this).balance >= amount,
            "Insufficient balance"
        );

        (bool success, bytes memory returnData) =
            receiver.call{value: amount}(
                abi.encodeWithSignature("deposit()")
            );

        require(success, "Deposit call failed");
    }
}
