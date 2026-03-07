// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/StablecoinERC20.sol";

contract StablecoinERC20Test is Test {
    StablecoinERC20 token;
    address owner = address(this);
    address user = makeAddr("user");

    function setUp() public {
        token = new StablecoinERC20("AetherForge Vault Token", "AFV");
    }

    function testMint() public {
        token.mint(user, 1000);
        assertEq(token.balanceOf(user), 1000);
    }

    function testBurn() public {
        token.mint(user, 1000);
        token.burn(user, 500);
        assertEq(token.balanceOf(user), 500);
    }

    function testRoles() public {
        token.grantMintRole(user);
        vm.prank(user);
        token.mint(user, 1000);
        assertEq(token.balanceOf(user), 1000);
    }

    function testFailMintWithoutRole() public {
        vm.prank(user);
        vm.expectRevert();
        token.mint(user, 1000);
    }
}