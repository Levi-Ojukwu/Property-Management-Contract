// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.5.0
pragma solidity ^0.8.27;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract LeviToken is ERC20 {
    uint8 constant decimal = 18;
    uint256 total_supply;

    constructor(uint256 _initial_supply) ERC20("LeviToken", "LTK") {
        total_supply = _initial_supply;
        _mint(msg.sender, total_supply);
    }
}