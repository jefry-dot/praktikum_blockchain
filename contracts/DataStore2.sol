// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "./DataStore1.sol";

contract DataStore2 is DataStore1 {
    // Fungsi baca data dari DataStore1
    function readData() public view returns (uint256) {
        return data; // bisa diakses karena internal
    }

    // Override fungsi doSomething()
    function doSomething() public pure override returns (string memory) {
        return "Doing something different in DataStore2";
    }
}
