# Mock-NFT: Gasless NFT Claim System

## Overview

This project implements a gasless NFT claim system on Ethereum using a custom ERC721 smart contract. Users can claim NFTs for specific products without paying gas, by redeeming unique codes and providing EIP-712 signatures. The project uses Hardhat for development, deployment, and testing.

## Features
- ERC721 NFTs with metadata (using OpenZeppelin ERC721URIStorage)
- Product-based NFT supply and claim tracking
- Gasless claim mechanism via EIP-712 signature verification
- Unique code redemption to prevent double-claiming
- Owner-only product management

## Prerequisites
- Node.js (v14 or higher recommended)
- npm
- Hardhat (`npm install --save-dev hardhat`)
- (Optional) Metamask or other Ethereum wallet for frontend integration

## Project Structure
```
contracts/
  claimNft.sol          # Solidity contract implementing GaslessNFTClaim
scripts/
  deploy.js             # Hardhat deployment script
  test.js               # Integration/test script for contract
README.md               # This file
hardhat.config.js       # Hardhat configuration
package.json            # Project dependencies
```

## Setup
1. **Install dependencies**
   ```sh
   npm install
   ```
2. **Configure Hardhat**
   - Edit `hardhat.config.js` to set up your desired network (default: localhost or Hardhat Network).

## Deployment
1. **Compile the contract**
   ```sh
   npx hardhat compile
   ```
2. **Deploy to local or testnet**
   ```sh
   npx hardhat run scripts/deploy.js --network <network>
   ```
   - Replace `<network>` with your target (e.g., `localhost`, `goerli`, etc.).
   - The script outputs the deployed contract address and next steps for integration.

## Testing
1. **Run integration tests**
   ```sh
   npx hardhat test scripts/test.js
   ```
   - Or, if the test is a standalone script:
   ```sh
   node scripts/test.js
   ```
   - The test script checks contract deployment, signer availability, and contract loading.

## Contract Details
- **File:** `contracts/claimNft.sol`
- **Contract:** `GaslessNFTClaim`
- **Key Functions:**
  - `addProduct(productId, metadataURI, supply)`: Owner adds a new NFT product.
  - `claimNFT(productId, code, recipient, signature)`: User claims an NFT for a product using a unique code and EIP-712 signature. Verifies code and signature, mints NFT, and marks code as used.
- **Security:**
  - Uses OpenZeppelin libraries for ERC721, access control, and cryptography.
  - Prevents double-claiming via code tracking.
  - Only owner can add products.

## Scripts
- **Deployment:** `scripts/deploy.js`
  - Deploys the contract and prints integration instructions.
- **Testing:** `scripts/test.js`
  - Verifies contract deployment and basic claim functionality.

## Usage Example
1. **Deploy the contract** (see Deployment above)
2. **Add a product** (as contract owner):
   - Use Hardhat console or write a script to call `addProduct` with a product ID, metadata URI, and supply.
3. **Claim an NFT**
   - Obtain a signed message (off-chain) authorizing the claim.
   - Call `claimNFT` with the product ID, unique code, recipient address, and signature.
   - The contract verifies and mints the NFT if valid.

## Notes
- Make sure to use unique codes and signatures for each claim to prevent replay attacks.
- For frontend integration, use the contract address output by `deploy.js` and interact using ethers.js/web3.js.
- For production/deployment, audit the contract and test thoroughly on testnets before mainnet use.

## License
MIT
