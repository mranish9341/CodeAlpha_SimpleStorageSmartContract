// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleStorage {

    // State variable
    int private value;

    // Event to track value changes
    event ValueChanged(int newValue);

    // Constructor
    constructor() {
        value = 0;
    }

    // Increment function
    function increment() public {
        value += 1;
        emit ValueChanged(value);
    }

    // Decrement function
    function decrement() public {
        value -= 1;
        emit ValueChanged(value);
    }

    // Function to set custom value
    function setValue(int _value) public {
        value = _value;
        emit ValueChanged(value);
    }

    // Read value
    function getValue() public view returns (int) {
        return value;
    }
}