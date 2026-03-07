# Deployment Guide for AetherForge Vault

## Prerequisites
- Foundry, Bun, CRE CLI
- Testnet funds

## Phase 1: Deploy Stablecoin and Basic Consumer
forge install
source .env
forge create contracts/StablecoinERC20.sol:StablecoinERC20 --rpc-url $SEPOLIA_RPC --private-key $PRIVATE_KEY --broadcast --constructor-args "AetherForge Vault Token" "AFV"
# Note deployed address

forge create contracts/MintingConsumerWithACE.sol:MintingConsumerWithACE --rpc-url $SEPOLIA_RPC --private-key $PRIVATE_KEY --broadcast
# Note deployed address

## Phase 2: Deploy on Fuji, CCIP Setup
# Similar for Fuji
forge create contracts/StablecoinERC20.sol:StablecoinERC20 --rpc-url $FUJI_RPC --private-key $PRIVATE_KEY --broadcast --constructor-args "AetherForge Vault Token" "AFV"

## Phase 3: Deploy ACE
forge script script/DeployACESystem.s.sol --rpc-url $SEPOLIA_RPC --private-key $PRIVATE_KEY --broadcast

## Update config.json with addresses

## Test Workflow
cd bank-stablecoin-por-ace-ccip-workflow
bun install
cd ..
cre workflow simulate bank-stablecoin-por-ace-ccip-workflow --target local-simulation --broadcast --http-payload http_trigger_payload.json