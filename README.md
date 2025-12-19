# NFT Marketplace

A decentralized NFT marketplace smart contract built with Solidity and Foundry. This marketplace allows users to list, buy, and cancel ERC721 NFT listings in a secure and trustless manner.

## Features

- **List NFTs**: Sellers can list their ERC721 NFTs for sale at a specified price
- **Buy NFTs**: Buyers can purchase listed NFTs by paying the exact listing price in ETH
- **Cancel Listings**: Sellers can cancel their active listings at any time
- **Security**: Protected against reentrancy attacks with OpenZeppelin's ReentrancyGuard
- **Event Emission**: Comprehensive event logging for all marketplace actions
- **Gas Optimized**: Efficient storage patterns and minimal state changes

## Contract Architecture

### Main Components

**NFTMarketplace.sol**
- Core marketplace contract handling all listing and trading logic
- Uses OpenZeppelin's ReentrancyGuard for security
- Supports any ERC721 compliant NFT contract

### Key Functions

- `listNFT(address _nftAddress, uint256 _tokenId, uint256 _price)` - List an NFT for sale
- `buyNFT(address _nftAddress, uint256 _tokenId)` - Purchase a listed NFT
- `cancelList(address _nftAddress, uint256 _tokenId)` - Cancel an active listing

### Events

- `NFTListed` - Emitted when an NFT is listed for sale
- `NFTSold` - Emitted when an NFT is successfully sold
- `NFTCancelled` - Emitted when a listing is cancelled

## Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation) - Ethereum development toolkit
- [Git](https://git-scm.com/downloads) - Version control

## Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd nft-market-place
```

2. Install dependencies:
```bash
forge install
```

3. Build the project:
```bash
forge build
```

## Usage

### Testing

Run all tests:
```bash
forge test
```

Run tests with verbosity:
```bash
forge test -vv
```

Run tests with gas reporting:
```bash
forge test --gas-report
```

Run specific test:
```bash
forge test --match-test testListNFTCorreclty
```

### Deployment

1. Set up your environment variables:
```bash
export PRIVATE_KEY=your_private_key
export RPC_URL=your_rpc_url
```

2. Deploy to a network:
```bash
forge script script/Deploy.s.sol:DeployScript --rpc-url $RPC_URL --private-key $PRIVATE_KEY --broadcast
```

### Local Development

Start a local Anvil node:
```bash
anvil
```

Deploy to local network:
```bash
forge script script/Deploy.s.sol:DeployScript --rpc-url http://localhost:8545 --private-key <anvil_private_key> --broadcast
```

## How It Works

### Listing an NFT

1. NFT owner approves the marketplace contract to transfer their NFT
2. Owner calls `listNFT()` with the NFT contract address, token ID, and desired price
3. Listing is stored on-chain and an event is emitted

### Buying an NFT

1. Buyer calls `buyNFT()` with exact ETH amount matching the listing price
2. NFT is transferred from seller to buyer via `safeTransferFrom`
3. Payment is sent to the seller
4. Listing is removed from storage

### Cancelling a Listing

1. Only the original seller can cancel their listing
2. Listing is deleted from storage
3. NFT remains with the owner

## Security Features

- **Reentrancy Protection**: All state-changing functions use `nonReentrant` modifier
- **Ownership Verification**: Ensures only NFT owners can list their tokens
- **Price Validation**: Prevents zero-price listings
- **Exact Payment**: Requires exact payment amount for purchases
- **Safe Transfers**: Uses `safeTransferFrom` for ERC721 transfers

## Project Structure

```
.
├── src/
│   └── NFTMarketplace.sol    # Main marketplace contract
├── test/
│   └── NFTMarketplace.t.sol  # Comprehensive test suite
├── script/                    # Deployment scripts
├── lib/                       # Dependencies (forge-std, OpenZeppelin)
├── foundry.toml              # Foundry configuration
└── README.md                 # This file
```

## Dependencies

- [OpenZeppelin Contracts](https://github.com/OpenZeppelin/openzeppelin-contracts) - Secure smart contract library
- [Forge Standard Library](https://github.com/foundry-rs/forge-std) - Testing utilities

## Test Coverage

The test suite includes:
- ✅ Minting NFTs
- ✅ Listing validation (price, ownership)
- ✅ Successful listing creation
- ✅ Cancellation by owner
- ✅ Cancellation authorization checks
- ✅ Purchase validation (listing existence, payment amount)
- ✅ Successful NFT purchase and fund transfer

## Gas Optimization

- Uses `delete` for clearing storage slots (gas refund)
- Minimal storage reads with memory caching
- Efficient mapping structure for listings

## Known Limitations

- Marketplace does not charge fees (can be added)
- No offer/bidding system (fixed price only)
- No listing expiration mechanism
- Seller must approve marketplace contract before listing

## Future Enhancements

- Add marketplace fee mechanism
- Implement auction/bidding functionality
- Add listing expiration timestamps
- Support for ERC1155 tokens
- Batch listing and purchasing
- Price updates for active listings

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new features
5. Ensure all tests pass
6. Submit a pull request

## License

This project is licensed under the MIT License.

## Development Commands

### Formatting
```bash
forge fmt
```

### Gas Snapshots
```bash
forge snapshot
```

### Anvil Local Node
```bash
anvil
```

### Cast (Interact with contracts)
```bash
cast <subcommand>
```

### Help
```bash
forge --help
anvil --help
cast --help
```

## Contact

For questions or support, please open an issue in the repository.
