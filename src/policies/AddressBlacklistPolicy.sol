// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@chainlink/ace/contracts/interfaces/IPolicy.sol";

contract AddressBlacklistPolicy is IPolicy {
    mapping(address => bool) public blacklisted;
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function evaluate(bytes calldata data) external view returns (bool) {
        (address addr) = abi.decode(data, (address));
        return !blacklisted[addr];
    }

    function addToBlacklist(address addr) external {
        require(msg.sender == owner, "Only owner");
        blacklisted[addr] = true;
    }
}