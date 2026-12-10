// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MagicNumberHack {}

/**
 *
 * CREATION BYTECODE -> CODECOPY(0, 10, 8); RETURN(0, 8);
 *
 * PUSH1 0x08   - 6008
 * PUSH1 0x0A   - 600A
 * PUSH0        - 5F
 * CODECOPY     - 39
 * PUSH1 0x08   - 6008
 * PUSH0        - 5F
 * RETURN       - F3
 *
 */

/**
 *
 * RUNTIME BYTECODE -> MSTORE(0, 42); RETURN (0, 32);
 *
 * PUSH1 0x2A   - 602A
 * PUSH0        - 5F
 * MSTORE       - 52
 * PUSH1 0x20   - 6020
 * PUSH0        - 5F
 * RETURN       - F3
 */

// Complete deployment bytecode: 18 bytes (creation 10 bytes + solution 8 bytes)
// PUSH0 (0x5F) was introduced by EIP-3855
// and requires a Shanghai-compatible EVM.
// This allows us to save 2 bytes.
// 6008-600A-5F-39 6008-5F-F3 / 602A-5F-52 6020-5F-F3

/**
 *
 * We deploy the contract by submitting the complete initialisation code
 * > cast send --rpc-url ${SEPOLIA_RPC_URL} --account updraft --create 0x6008600A5F3960085FF3602A5F5260205FF3
 *
 * Testing the actual call (the EVM does not care what function signature is provided by the caller, it just executes the code)
 * >cast call --rpc-url ${SEPOLIA_RPC_URL} ${MAGIC_NUMBER_HACK_ADDRESS} "whatIsTheMeaningOfLife()(uint256)"
 *
 * We provide the contract address to the Ethernaut contract to complete the challenge
 * > cast send --rpc-url ${SEPOLIA_RPC_URL} --account updraft  ${MAGIC_NUMBER_ADDRESS} "setSolver(address)" ${MAGIC_NUMBER_HACK_ADDRESS}
 */