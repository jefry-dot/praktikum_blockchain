// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract SimpleStorage {
    uint256 public favoriteNumber;

    // Fungsi untuk menyimpan angka
    function store(uint256 _favoriteNumber) public {
        favoriteNumber = _favoriteNumber;
    }

    // Definisi struct
    struct Person {
        uint256 favoriteNumber;
        string name;
    }

    // Contoh data 1 orang
    Person public person = Person({favoriteNumber: 9, name: "ZebereleZe"});

    // Array untuk simpan banyak orang
    Person[] public people;

    // Mapping nama ke angka favorit
    mapping(string => uint256) public nameToFavoriteNumber;

    // Fungsi menambahkan orang baru ke array + mapping
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        people.push(Person(_favoriteNumber, _name));
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}
