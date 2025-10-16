# Random Winner Picker Contract

A Solidity smart contract for randomly selecting winners from a pool of participants, built for the Flow Hackathon.

## 📋 Contract Details

**Contract Address:** `0x1a46e58b759B4e566182F0B3eeB202a3Aa338331`

**Network:** Flow EVM

**Hackathon:** Flow Hackathon

**Solidity Version:** ^0.8.0

## 🎯 Features

- **Open Participation**: Anyone can enter the contest
- **One Entry Per Address**: Each address can only enter once per round
- **Random Winner Selection**: Uses blockchain data for randomness
- **Owner Controls**: Only the contract owner can pick winners and reset
- **Transparent**: All participants are publicly visible
- **Event Logging**: All major actions emit events for tracking

## 🔧 Main Functions

### For Participants

#### `enter()`
Join the contest as a participant.
- **Access:** Public
- **Requirements:** 
  - Contest must be open
  - Address hasn't already entered
- **Gas Cost:** Low

```solidity
// Call this function to enter the contest
enter()
```

### For Owner Only

#### `pickWinner()`
Randomly select a winner from all participants.
- **Access:** Owner only
- **Returns:** Address of the winner
- **Effects:**
  - Closes the contest
  - Records winner and timestamp
  - Emits `WinnerSelected` event

```solidity
// Owner calls this to pick a winner
pickWinner()
```

#### `reset()`
Reset the contract for a new round.
- **Access:** Owner only
- **Effects:**
  - Clears all participants
  - Resets entry status for all addresses
  - Opens the contest again
  - Emits `ContestReset` event

```solidity
// Owner calls this to start a new round
reset()
```

#### `toggleContest()`
Open or close the contest manually.
- **Access:** Owner only
- **Effects:** Toggles the `isOpen` status

#### `transferOwnership(address newOwner)`
Transfer contract ownership to a new address.
- **Access:** Owner only
- **Parameters:** 
  - `newOwner`: Address of the new owner

### View Functions (Read-Only)

#### `getParticipantsCount()`
Returns the total number of participants.
```solidity
uint256 count = getParticipantsCount()
```

#### `getAllParticipants()`
Returns an array of all participant addresses.
```solidity
address[] memory participantList = getAllParticipants()
```

#### `hasEntered(address)`
Check if an address has already entered.
```solidity
bool entered = hasEntered(0xYourAddress)
```

## 📊 State Variables

| Variable | Type | Description |
|----------|------|-------------|
| `owner` | address | Contract owner address |
| `participants` | address[] | Array of all participants |
| `lastWinner` | address | Address of the most recent winner |
| `lastWinningTimestamp` | uint256 | Timestamp when last winner was selected |
| `isOpen` | bool | Whether the contest is currently accepting entries |

## 📡 Events

### `ParticipantEntered(address indexed participant)`
Emitted when someone enters the contest.

### `WinnerSelected(address indexed winner, uint256 timestamp)`
Emitted when a winner is selected.

### `ContestReset()`
Emitted when the contest is reset.

## 🚀 How to Use

### For Participants

1. Connect your Flow EVM-compatible wallet
2. Ensure the contest is open (`isOpen` = true)
3. Call the `enter()` function
4. Wait for the owner to pick a winner
5. Check `lastWinner` to see if you won

### For Contract Owner

1. **Start Contest**: Deploy contract (contest opens automatically)
2. **Monitor**: Check `getParticipantsCount()` to see entries
3. **Pick Winner**: Call `pickWinner()` when ready
4. **Announce Winner**: Share the `lastWinner` address
5. **New Round**: Call `reset()` to start fresh

## 🌊 Flow EVM Integration

This contract is deployed on Flow EVM, bringing the power of Solidity smart contracts to the Flow blockchain. Flow EVM provides:

- **EVM Compatibility**: Write Solidity contracts and deploy them on Flow
- **Low Gas Fees**: Benefit from Flow's efficient blockchain architecture
- **Fast Transactions**: Quick confirmation times
- **Flow Ecosystem**: Access to Flow's growing DeFi and NFT ecosystem

### Interacting on Flow EVM

You can interact with this contract using:
- MetaMask (configured for Flow EVM)
- Flow Wallet with EVM support
- Web3.js or Ethers.js libraries
- Remix IDE (connected to Flow EVM)

## ⚠️ Important Notes

### Randomness
This contract uses `block.timestamp` and `block.prevrandao` for randomness. This is suitable for:
- ✅ Hackathon projects
- ✅ Community giveaways
- ✅ Low-stakes contests
- ✅ Educational purposes

**NOT recommended for:**
- ❌ High-value lotteries
- ❌ Financial applications
- ❌ Situations where validators could profit from manipulation

For production high-stakes applications, consider using Chainlink VRF or similar oracle solutions.

### Security Considerations

- Only the owner can pick winners and reset the contract
- Participants cannot enter multiple times with the same address
- The contest can be closed to prevent new entries
- All actions are transparent and recorded on-chain
- Built for Flow Hackathon demonstration purposes

## 📝 Example Workflow

```solidity
// 1. Alice enters the contest
contract.enter() // Called by 0xAlice...

// 2. Bob enters the contest
contract.enter() // Called by 0xBob...

// 3. Charlie enters the contest
contract.enter() // Called by 0xCharlie...

// 4. Owner checks participants
contract.getParticipantsCount() // Returns: 3

// 5. Owner picks a winner
contract.pickWinner() // Returns winner address, e.g., 0xBob...

// 6. Check the winner
contract.lastWinner() // Returns: 0xBob...

// 7. Owner resets for next round
contract.reset()
```

## 🛠️ Deployment Information

- **Platform**: Flow EVM
- **IDE**: Remix IDE
- **Dependencies**: None (fully self-contained)
- **Owner**: Set to deployer address at deployment
- **Purpose**: Flow Hackathon Project

## 🏆 Flow Hackathon

This project was created for the Flow Hackathon, demonstrating:
- EVM compatibility on Flow blockchain
- Simple and transparent lottery mechanics
- Community engagement tools
- Smart contract development on Flow

## 🔗 Useful Links

- [Flow EVM Documentation](https://developers.flow.com/evm/about)
- [Flow EVM Block Explorer](https://evm.flowscan.io/)
- Contract Address: `0x1a46e58b759B4e566182F0B3eeB202a3Aa338331`



**Built with ❤️ for the Flow Hackathon**
