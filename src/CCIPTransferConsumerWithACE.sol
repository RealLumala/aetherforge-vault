// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@chainlink/contracts-ccip/src/v0.8/ccip/interfaces/IRouterClient.sol";
import "@chainlink/ace/contracts/interfaces/IPolicyEngine.sol";
import "./StablecoinERC20.sol";

contract CCIPTransferConsumerWithACE {
    StablecoinERC20 public stablecoin;
    IRouterClient public router;
    IPolicyEngine public policyEngine;
    address public forwarder;

    constructor(address _stablecoin, address _router, address _policyEngine, address _forwarder) {
        stablecoin = StablecoinERC20(_stablecoin);
        router = IRouterClient(_router);
        policyEngine = IPolicyEngine(_policyEngine);
        forwarder = _forwarder;
    }

    function onReport(bytes calldata report, bytes calldata extra) external {
        require(msg.sender == forwarder, "Only forwarder");
        (address receiver, uint256 amount, uint64 destinationChain) = abi.decode(report, (address, uint256, uint64));

        // ACE check (e.g., volume)
        require(policyEngine.evaluate(receiver, amount), "ACE policy failed");

        stablecoin.approve(address(router), amount);
        // CCIP send logic
        router.ccipSend(destinationChain, /* message */);
        stablecoin.burn(msg.sender, amount);  // Burn on source
    }
}