// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Grades {
    address public teacher;

    mapping(bytes32 => uint256) private grades;

    event StudentEvaluated(bytes32 indexed studentHash);

    modifier onlyTeacher() {
        require(msg.sender == teacher, "not enough permissions");
        _;
    }

    constructor() {
        teacher = msg.sender;
    }

    function evaluate(
        string memory studentId,
        uint256 grade
    ) external onlyTeacher {
        bytes32 studentHash = keccak256(abi.encodePacked(studentId));
        grades[studentHash] = grade;

        emit StudentEvaluated(studentHash);
    }

    function viewGrade(
        string memory studentId
    ) external view returns (uint256) {
        bytes32 studentHash = keccak256(abi.encodePacked(studentId));
        return grades[studentHash];
    }
}
