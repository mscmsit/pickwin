// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomWinnerPicker {
    address public owner;
    address[] public participants;
    address public lastWinner;
    uint256 public lastWinningTimestamp;
    bool public isOpen;
    
    mapping(address => bool) public hasEntered;
    
    event ParticipantEntered(address indexed participant);
    event WinnerSelected(address indexed winner, uint256 timestamp);
    event ContestReset();
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this");
        _;
    }
    
    modifier contestOpen() {
        require(isOpen, "Contest is not open");
        _;
    }
    
    constructor() {
        owner = msg.sender;
        isOpen = true;
    }
    
    function enter() public contestOpen {
        require(!hasEntered[msg.sender], "Already entered");
        
        participants.push(msg.sender);
        hasEntered[msg.sender] = true;
        
        emit ParticipantEntered(msg.sender);
    }
    
    function pickWinner() public onlyOwner returns (address) {
        require(participants.length > 0, "No participants");
        
        uint256 randomIndex = _generateRandomNumber() % participants.length;
        address winner = participants[randomIndex];
        
        lastWinner = winner;
        lastWinningTimestamp = block.timestamp;
        isOpen = false;
        
        emit WinnerSelected(winner, block.timestamp);
        
        return winner;
    }
    
    function reset() public onlyOwner {
        for (uint256 i = 0; i < participants.length; i++) {
            hasEntered[participants[i]] = false;
        }
        
        delete participants;
        isOpen = true;
        
        emit ContestReset();
    }
    
    function _generateRandomNumber() private view returns (uint256) {
        return uint256(keccak256(abi.encodePacked(
            block.timestamp,
            block.prevrandao,
            participants.length,
            msg.sender
        )));
    }
    
    function getParticipantsCount() public view returns (uint256) {
        return participants.length;
    }
    
    function getAllParticipants() public view returns (address[] memory) {
        return participants;
    }
    
    function toggleContest() public onlyOwner {
        isOpen = !isOpen;
    }
    
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid address");
        owner = newOwner;
    }
}
