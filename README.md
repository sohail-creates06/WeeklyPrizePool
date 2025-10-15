# Weekly Prize Pool Smart Contract

A simple Ethereum smart contract for a **weekly prize pool lottery** where users enter by sending Ether, and a winner is selected once every week to receive the entire prize pool.

---

## Features

* **Enter the prize pool:** Users join the lottery by sending ETH to the contract.
* **Weekly winner selection:** Anyone can trigger winner selection once per week.
* **Random winner selection:** Uses `block.prevrandao` for pseudo-randomness (post-Ethereum merge).
* **Automatic prize distribution:** Winner receives the entire balance of the contract.
* **Pool resets weekly:** The list of participants is cleared after each draw.

---

## Important Notes

* The contract uses **pseudo-randomness** based on blockchain data and **is not secure for large-value or production lotteries**.
* For secure randomness, consider integrating **Chainlink VRF** or a trusted oracle.
* Winner selection is **manually triggered** by calling `selectWinner()` after one week has passed since the last draw.
* No constructor or external imports are used — simple and self-contained.

---

## Contract Details

### Functions

* `enter()` — Payable function for users to enter the pool by sending ETH.
* `selectWinner()` — Selects a winner if at least 7 days have passed since the last draw; sends the prize pool to the winner and resets the pool.
* `getPlayersCount()` — Returns the number of current participants.
* `timeUntilNextDraw()` — Returns the seconds remaining until the next winner can be selected (0 if eligible).

### Variables

* `players` — Dynamic array of participant addresses.
* `lastWinner` — Address of the most recent winner.
* `lastDrawTime` — Timestamp of the last winner selection.
* `WEEK_DURATION` — Constant representing 7 days (in seconds).

---

## Solidity Version

Written in Solidity `^0.8.18` to utilize `block.prevrandao` for randomness after the Ethereum merge.

---

## Usage Example

1. Deploy the contract.
2. Participants enter by calling `enter()` with some ETH.
3. After one week, call `selectWinner()` to pick and reward a winner.
4. The pool resets, allowing new participants for the next week.

---

## Disclaimer

This contract is for educational or demo purposes only. Do **not** use it for high-value gambling or lottery without implementing secure randomness and proper security audits.

---
