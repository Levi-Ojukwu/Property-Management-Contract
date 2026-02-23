// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {LeviToken} from "./ERC20.sol";

contract PropertyManagement is LeviToken {
    error NOT_OWNER();
    error NOT_FOR_SALE();
    error ALREADY_SOLD();
    error INSUFFICIENT_FUNDS();

    address public buyer;
    address public owner;
    uint8 public id;
    string public propertyName;
    string public propertyLocation;
    uint256 public propertyPrice;
    address public owner;
    bool public isForSale;
    bool public isSold;

    struct Property {

        uint8 id;
        string name;
        string location;
        uint256 price;
        address owner;
        bool isForSale;
        bool isSold;
    }

    Property[] public properties;
    uint8 property_Id;

    event PropertyListed(string name, string location, uint256 price);
    event PropertyPurchased(string name, string location, uint256 price, address newOwner);
    event propertyRemoved(string name, string location);

    constructor() LeviToken(1000000 * (10 ** uint8(decimal))) {
        owner = msg.sender;
    }

    modifier onlyOwner {
        if (msg.sender != owner) {
            revert NOT_OWNER();
        }
        _; 
    }

    function createProperty(string memory _name, string memory _location, uint256 _price) public onlyOwner returns(string memory, string memory, uint256) {
        property_Id = property_Id + 1;

        properties.push(Property(property_Id, _name, _location, _price, msg.sender, true, false));

        emit PropertyListed(_name, _location, _price);

        return (_name, _location, _price);
    } 

    function buyProperty(uint8 _id) public {
        Property memory property = properties[_id - 1];

        if (!property.isForSale) {
            revert NOT_FOR_SALE();
        }

        if (property.isSold) {
            revert ALREADY_SOLD();
        }

        if (balanceOf(msg.sender) < property.price) {
            revert INSUFFICIENT_FUNDS();
        }

        _transfer(msg.sender, property.owner, property.price);
        property.owner = msg.sender;
        property.isForSale = false;
        property.isSold = true;

        emit PropertyPurchased(property.name, property.location, property.price, msg.sender);
    }

    function removeProperty(uint8 _id) public onlyOwner {
        Property memory property = properties[_id - 1];

        if (property.isSold) {
            revert ALREADY_SOLD();
        }

        for (uint8 i; i < properties.length; i++) {
            if (properties[i].id == _id) {
                properties[i] = properties[properties.length - 1];
                properties.pop();
            }
        }

        emit propertyRemoved(property.name, property.location);
    }

    function getAllProperties() public view returns (Property[] memory) {
        return properties;
    }
}
