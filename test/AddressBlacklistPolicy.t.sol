// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/policies/AddressBlacklistPolicy.sol";

contract AddressBlacklistPolicyTest is Test {
    AddressBlacklistPolicy policy;
    address user = makeAddr("user");

    function setUp() public {
        policy = new AddressBlacklistPolicy();
    }

    function testEvaluatePass() public {
        bytes memory data = abi.encode(user);
        bool result = policy.evaluate(data);
        assertTrue(result);
    }

    function testEvaluateFail() public {
        policy.addToBlacklist(user);
        bytes memory data = abi.encode(user);
        bool result = policy.evaluate(data);
        assertFalse(result);
    }

    function testFailNonOwnerAdd() public {
        vm.prank(user);
        vm.expectRevert("Only owner");
        policy.addToBlacklist(user);
    }
}