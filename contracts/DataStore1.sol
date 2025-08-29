// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract DataStore1 {
    uint256 internal data;

    // Simpan data
    function storeData(uint256 _data) public {
        data = _data;
    }

    // Fungsi dasar untuk dioverride
    function doSomething() public virtual returns (string memory) {
        return "Doing something in DataStore1d";
    }

    // Fungsi untuk baca data internal
    function getData() public view returns (uint256) {
        return data;
    }
}
