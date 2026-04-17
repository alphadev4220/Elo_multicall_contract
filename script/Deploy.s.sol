// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Script.sol";
import "../src/EloMulticallV2.sol";

contract DeployMulticall is Script {
    function run() external {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerKey);
        EloMulticallV2 mc = new EloMulticallV2();
        console.log("EloMulticallV2 deployed at:", address(mc));
        vm.stopBroadcast();
    }
}
