pragma solidity >=0.4.4 < 0.7.0;
pragma experimental ABIEncoderV2;

// example
// Student | ID | grade
// Marcos | 77755N | 5

contract grades {
    // Teacher Address
    address public teacher;

    // constructor
    // owner: person that deploy the contract 
    constructor () public {
        teacher = msg.sender
    }

    // Mapping to link the student`s identity hash with the exam grade 
    mapping(bytes32 => uint) Grades;

    // Array to allocate what students that request an exam review
    string [] reviews;

    // Events
    event student_evaluated(bytes32); // this event return an bytes
    event review_exam(string);

    // this function only will be executed by the teacher
    function Evaluate(string memory _idStudent, unit _grade) public onlyTeacher(msg.sender) {
        // Student`s identity hash
        bytes32 hash_idStudent = keccak256(abi.encodePacked(_idStudent));
        // reference bewteen the identity hash and grade
        grades[hash_idStudent] = _grade;

        // emit event
        emit student_evaluated(hash_idStudent );
    }

    modifier onlyTeacher(address _address) {
        // require the address must be equals to contract owner 
        require(teacher == _address, "doesn`t have enough permissions to execute this function")
        _;
    }

    // function to see the student`s grades
    function ViewGrades(string memory _idStudent) public view returns(uint) {
        // Student`s identity hash
        bytes32 hash_idStudent = keccak256(abi.encodePacked(_idStudent));
        uint student_grade = grades[hash_idStudent];
        // view grade
        return student_grade;
    }

    // function to request a review
    function Review() public {
        
    }
}