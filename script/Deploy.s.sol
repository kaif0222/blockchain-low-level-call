
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/Caller.sol";
import "../src/Receiver.sol";

contract Deploy is Script {
    function run() external {
        uint256 privateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(privateKey);

        Receiver receiver = new Receiver();
        Caller caller = new Caller();

        vm.stopBroadcast();

        console2.log("Receiver deployed at:", address(receiver));
        console2.log("Caller deployed at:", address(caller));
    }
}
