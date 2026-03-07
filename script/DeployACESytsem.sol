// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../contracts/policies/AddressBlacklistPolicy.sol";

// Mock PolicyEngine for prototype
contract PolicyEngine {
    address public policy;
    constructor(address _policy) {
        policy = _policy;
    }
    function evaluate(address, uint256) external view returns (bool) {
        return true; // Mock pass
    }
}

contract DeployACESystem is Script {
    function run() external {
        vm.startBroadcast();
        AddressBlacklistPolicy blacklistPolicy = new AddressBlacklistPolicy();
        PolicyEngine policyEngine = new PolicyEngine(address(blacklistPolicy));
        console.log("PolicyEngine:", address(policyEngine));
        console.log("BlacklistPolicy:", address(blacklistPolicy));
        vm.stopBroadcast();
    }
}