# AetherForge Vault

Tagline: "Mint Stability from Verified Reality"

## Overview
Automated stablecoin mint/burn with real-world triggers using Chainlink CRE, PoR, ACE, CCIP.

## Setup
1. Clone and setup env.
2. Deploy contracts per DEPLOYMENT_GUIDE.md.
3. Simulate workflow.

## Testing
- PoR success: Use http_trigger_payload.json
- PoR fail: Set amount > reserves in mock-por-response.json
- ACE blacklist: Add address to policy and test.