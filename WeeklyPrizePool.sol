// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract WeeklyPrizePool {
    address[] public players;
    address public lastWinner;
    uint public lastDrawTime;
    uint public constant WEEK_DURATION = 7 days;

    // Users enter by sending ETH to the contract
    function enter() public payable {
        require(msg.value > 0, "Must send ETH to enter");
        players.push(msg.sender);
    }

    // Select a random winner and send them the entire prize pool
    function selectWinner() public {
        require(block.timestamp >= lastDrawTime + WEEK_DURATION, "Too early to pick winner");
        require(players.length > 0, "No participants");

        // Use prevrandao (post-Merge randomness source)
        uint randomIndex = uint(
            keccak256(
                abi.encodePacked(
                    block.timestamp,
                    block.prevrandao,
                    players.length
                )
            )
        ) % players.length;

        address winner = players[randomIndex];
        lastWinner = winner;
        lastDrawTime = block.timestamp;

        // Send the prize to the winner
        payable(winner).transfer(address(this).balance);

        // Reset players for the next week
        delete players;
    }

    // View number of players
    function getPlayersCount() public view returns (uint) {
        return players.length;
    }

    // Time left until next eligible draw
    function timeUntilNextDraw() public view returns (uint) {
        if (block.timestamp >= lastDrawTime + WEEK_DURATION) {
            return 0;
        } else {
            return (lastDrawTime + WEEK_DURATION) - block.timestamp;
        }
    }
}
