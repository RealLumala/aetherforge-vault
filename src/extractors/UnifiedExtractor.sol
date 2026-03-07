// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@chainlink/ace/contracts/interfaces/IExtractor.sol";

contract UnifiedExtractor is IExtractor {
    function extract(bytes calldata report) external pure returns (bytes[] memory) {
        (address to, uint256 amount) = abi.decode(report, (address, uint256));
        bytes[] memory params = new bytes[](2);
        params[0] = abi.encode(to);
        params[1] = abi.encode(amount);
        return params;
    }
}