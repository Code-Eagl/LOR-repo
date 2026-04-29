// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

contract LOR {
    struct Student{
    string name;
    string university;
    string program ;
    bool approved;
    }
    mapping(uint256=> Student) public student;

    uint public studentcount;
    
    function reqRcomendation(string memory _name,  string memory _university, string  memory _program)public returns(uint256){
       uint id=studentcount++;
       student[id]=Student({
         name:_name,
         university:_university,
         program:_program,
         approved:false
       });
       return id;
    }
    function approveRecomendation(uint _id) public{
        require(!student[_id].approved , "Recomendation already approved");
        student[_id].approved=true;
    }
    function getStudentDetails(uint _id) public view returns(string memory,string memory,string memory,bool ){
        return(
            student[_id].name,
            student[_id].university,
            student[_id].program,
            student[_id].approved
        );    
    }
}