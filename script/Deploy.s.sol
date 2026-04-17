// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;

import "forge-std/Script.sol";
import "../src/Multicall3.sol";

contract DeployMulticall is Script {
    function run() external {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerKey);
        Multicall3 mc = new Multicall3();
        console.log("Multicall3 deployed at:", address(mc));
        vm.stopBroadcast();
    }
}
