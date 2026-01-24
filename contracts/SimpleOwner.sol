// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleOwner {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function onlyOwnerCanCall() external view returns (string memory) {
        require(msg.sender == owner, "Not the owner");
        return "Hello, owner!";
    }
}



