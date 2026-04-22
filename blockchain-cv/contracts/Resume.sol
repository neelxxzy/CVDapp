// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Resume {
    struct Experience {
        string company;
        string role;
        string year;
    }

    struct UserProfile {
        string fullName;
        string bio;
        bool exists;
    }

    mapping(address => UserProfile) public profiles;
    mapping(address => Experience[]) public history;

    function createProfile(string memory _name, string memory _bio) public {
        profiles[msg.sender] = UserProfile(_name, _bio, true);
    }

    function addExperience(string memory _company, string memory _role, string memory _year) public {
        require(profiles[msg.sender].exists, "Create a profile first");
        history[msg.sender].push(Experience(_company, _role, _year));
    }

    function getExperience(address _user) public view returns (Experience[] memory) {
        return history[_user];
    }
}