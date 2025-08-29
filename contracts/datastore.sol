// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DataStore {
    struct Person {
        string nama;
        string alamat;
        string tanggalLahir;
        string jenisKelamin;
    }

    Person[] public persons;

    // Menyimpan data orang ke array
    function storeData(
        string memory _nama,
        string memory _alamat,
        string memory _tanggalLahir,
        string memory _jenisKelamin
    ) public {
        persons.push(Person(_nama, _alamat, _tanggalLahir, _jenisKelamin));
    }

    // Membaca data berdasarkan index array
    function getPerson(uint256 index) public view returns (
        string memory,
        string memory,
        string memory,
        string memory
    ) {
        Person memory p = persons[index];
        return (p.nama, p.alamat, p.tanggalLahir, p.jenisKelamin);
    }
}
