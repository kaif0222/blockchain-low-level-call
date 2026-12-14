
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/Caller.sol";
import "../src/Receiver.sol";

contract LowLevelCallTest is Test {
    Caller caller;
    Receiver receiver;

    function setUp() public {
        caller = new Caller();
        receiver = new Receiver();

        // Give Caller 2 ETH for testing
        vm.deal(address(caller), 2 ether);
    }

    // Test 1: Send ETH using empty calldata
    function testSendETHUsingReceive() public {
        caller.addEth(payable(address(receiver)), 1 ether);

        assertEq(address(caller).balance, 1 ether);
        assertEq(address(receiver).balance, 1 ether);
        assertEq(receiver.totalReceived(), 1 ether);
    }

    // Test 2: Call deposit() using encoded calldata
    function testCallDepositFunction() public {
        caller.callDeposit(payable(address(receiver)), 1 ether);

        assertEq(address(caller).balance, 1 ether);
        assertEq(address(receiver).balance, 1 ether);
        assertEq(receiver.totalReceived(), 1 ether);
    }

    // Test 3: Caller cannot send more ETH than it owns
    function testInsufficientBalance() public {
        vm.expectRevert(
            abi.encodeWithSignature(
                "Error(string)",
                "Insufficient balance"
            )
        );

        caller.addEth(payable(address(receiver)), 3 ether);
    }

    // Test 4: Receiver can receive ETH directly through deposit()
    function testDirectDeposit() public {
        vm.deal(address(this), 1 ether);

        receiver.deposit{value: 1 ether}();

        assertEq(address(receiver).balance, 1 ether);
        assertEq(receiver.totalReceived(), 1 ether);
    }
}
