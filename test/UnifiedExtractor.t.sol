// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/extractors/UnifiedExtractor.sol";

contract UnifiedExtractorTest is Test {
    UnifiedExtractor extractor;

    function setUp() public {
        extractor = new UnifiedExtractor();
    }

    function testExtract() public {
        address to = makeAddr("to");
        uint256 amount = 1000;
        bytes memory report = abi.encode(to, amount);
        bytes[] memory params = extractor.extract(report);
        assertEq(params.length, 2);
        assertEq(abi.decode(params[0], (address)), to);
        assertEq(abi.decode(params[1], (uint256)), amount);
    }
}