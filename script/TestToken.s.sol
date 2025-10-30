// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {TestToken} from "../src/TestToken.sol";

contract DeployScript is Script {
    function run() external {
        
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        vm.startBroadcast(deployerPrivateKey);
        
        
        TestToken token = new TestToken(
            "Test Token",           // name
            "TTK",               // symbol
            18,                  // decimals
            1000000 * 10**18    // initial supply (1 million tokens)
        );
        
        console.log("Token deployed at:", address(token));
        
        vm.stopBroadcast();
    }
}
