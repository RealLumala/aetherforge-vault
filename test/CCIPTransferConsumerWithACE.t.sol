// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/CCIPTransferConsumerWithACE.sol";
import "../contracts/StablecoinERC20.sol";
import "../contracts/policies/AddressBlacklistPolicy.sol";

contract CCIPTransferConsumerWithACETest is Test {
    StablecoinERC20 token;
    AddressBlacklistPolicy policy;
    PolicyEngine policyEngine;
    CCIPTransferConsumerWithACE consumer;
    address router = makeAddr("router");
    address forwarder = makeAddr("forwarder");
    address user = makeAddr("user");

    function setUp() public {
        token = new StablecoinERC20("AFV", "AFV");
        policy = new AddressBlacklistPolicy();
        policyEngine = new PolicyEngine(address(policy));
        consumer = new CCIPTransferConsumerWithACE(address(token), router, address(policyEngine), forwarder);
        token.grantBurnRole(address(consumer));
        token.mint(address(this), 1000);
        token.approve(address(consumer), 1000);
    }

    function testFulfillTransfer() public {
        bytes memory data = abi.encode(user, 1000, uint64(123));
        vm.prank(forwarder);
        vm.expectEmit(true, true, false, true);
        emit CCIPTransferConsumerWithACE.TransferRequested(bytes32(0));
        consumer.fulfill(data);
    }

    function testFailACE() public {
        policy.addToBlacklist(user);
        bytes memory data = abi.encode(user, 1000, uint64(123));
        vm.prank(forwarder);
        vm.expectRevert("ACE failed");
        consumer.fulfill(data);
    }
}