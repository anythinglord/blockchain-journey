// SPDX-License-Identifier: MIT
// Version
pragma solidity >=0.8.4;

// import smartcontract from Openzeppelin
import "@openzeppelin/contracts@4.5.0/token/ERC721/ERC721.sol";

// smart contract declaration
contract FirstContract is ERC721 {
    // address of person that deploy the contract
    address public owner;

    constructor(string memory _name, string memory _symbol) ERC721(_name, _symbol ) {
        owner = msg.sender;
    }
}

