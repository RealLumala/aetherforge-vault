// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/MintingConsumerWithACE.sol";
import "../contracts/StablecoinERC20.sol";
import "../contracts/policies/AddressBlacklistPolicy.sol";

contract MintingConsumerWithACETest is Test {
    StablecoinERC20 token;
    AddressBlacklistPolicy policy;
    PolicyEngine policyEngine; // Use mock from script
    MintingConsumerWithACE consumer;
    address forwarder = makeAddr("forwarder");
    address user = makeAddr("user");

    function setUp() public {
        token = new StablecoinERC20("AFV", "AFV");
        policy = new AddressBlacklistPolicy();
        policyEngine = new PolicyEngine(address(policy));
        consumer = new MintingConsumerWithACE(address(token), address(policyEngine), forwarder);
        token.grantMintRole(address(consumer));
    }

    function testFulfillMint() public {
        bytes memory data = abi.encode(user, 1000);
        vm.prank(forwarder);
        consumer.fulfill(data);
        assertEq(token.balanceOf(user), 1000);
    }

    function testFailACEBlacklist() public {
        policy.addToBlacklist(user);
        bytes memory data = abi.encode(user, 1000);
        vm.prank(forwarder);
        vm.expectRevert("ACE failed");
        consumer.fulfill(data);
    }

    function testFailWrongCaller() public {
        bytes memory data = abi.encode(user, 1000);
        vm.expectRevert("Only forwarder");
        consumer.fulfill(data);
    }
}