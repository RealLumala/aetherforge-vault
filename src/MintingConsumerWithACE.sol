// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@chainlink/contracts/src/v0.8/interfaces/ForwarderInterface.sol";
import "@chainlink/ace/contracts/interfaces/IPolicyEngine.sol";
import "./StablecoinERC20.sol";

contract MintingConsumerWithACE {
    StablecoinERC20 public stablecoin;
    IPolicyEngine public policyEngine;
    address public forwarder;

    constructor(address _stablecoin, address _policyEngine, address _forwarder) {
        stablecoin = StablecoinERC20(_stablecoin);
        policyEngine = IPolicyEngine(_policyEngine);
        forwarder = _forwarder;
    }

    function onReport(bytes calldata report, bytes calldata extra) external {
        require(msg.sender == forwarder, "Only forwarder");
        (address to, uint256 amount) = abi.decode(report, (address, uint256));

        // ACE check
        require(policyEngine.evaluate(to, amount), "ACE policy failed");

        stablecoin.mint(to, amount);
    }
}