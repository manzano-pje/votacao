//SPDX-License-Identifier: MIT

pragma solidity ^0.8.13;

// Inicio do contrato
contract votacao {

    // ========================================
    // EVENTS
    // ========================================

    event Vote(uint256 indexed id, uint256 voteCount, string candidateName);
    event Winner(uint256 indexed id, uint256 voteCount, string candidateName);

    // ========================================
    // STRUCT
    // ========================================

    struct Candidate {
        uint256 id;
        string name;
        uint256 votes;
    }

    // ========================================
    // STATE VARIABLES
    // ========================================

    mapping(uint256 => Candidate)  candidates;
    mapping(address => bool)  hasVoted;
    uint256  nextCandidateId = 1;

    // ========================================
    // FUNCTIONS
    // ========================================

    function registerCandidate(string memory _nameCandidate) public {
        bytes memory nameBytes = bytes(_nameCandidate);
        
        if (nameBytes.length <= 4) {
            revert("Nome invalido. Minimo 5 caracteres");
        }

        candidates[nextCandidateId] = Candidate(nextCandidateId, _nameCandidate, 0);
        nextCandidateId++;
    }

    function voting(uint256 _idCandidate) public {
        if (hasVoted[msg.sender]) {
            revert("Eleitor ja votou!");
        }

        if (_idCandidate >= nextCandidateId || _idCandidate == 0) {
            revert("Candidato nao existe!");
        }

        candidates[_idCandidate].votes++;
        hasVoted[msg.sender] = true;
        
        emit Vote(_idCandidate, candidates[_idCandidate].votes, candidates[_idCandidate].name);
    }

    function getWinner() public returns (uint256 winnerId, string memory winnerName, uint256 winnerVotes) {
        uint256 maxVotes = 0;
        uint256 currentWinnerId = 0;

        for (uint256 i = 1; i < nextCandidateId; i++) {
            if (candidates[i].votes > maxVotes) {
                maxVotes = candidates[i].votes;
                currentWinnerId = candidates[i].id;
            }
        }

        emit Winner(currentWinnerId, maxVotes, candidates[currentWinnerId].name);

        return (currentWinnerId, candidates[currentWinnerId].name, maxVotes);
    }
}