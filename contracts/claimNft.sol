// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
import "@openzeppelin/contracts/utils/cryptography/EIP712.sol";

contract GaslessNFTClaim is ERC721URIStorage, Ownable, EIP712 {
    using ECDSA for bytes32;

    uint256 private _tokenIdCounter; // Replaced Counters.sol with a simple uint256 counter

    // Struct to define a product
    struct Product {
        string metadataURI;  // URI for product-specific metadata (e.g., IPFS link)
        uint256 supply;      // Total supply of the product
        uint256 claimed;     // Number of NFTs claimed for this product
    }

    // Mapping of productId to Product details
    mapping(uint256 => Product) public products;
    // Mapping to track used unique codes
    mapping(bytes32 => bool) public usedCodes;

    // EIP-712 typehash for structured data signing
    bytes32 private constant _CLAIM_TYPEHASH = 
        keccak256("Claim(uint256 productId,bytes32 code,address recipient)");

    constructor() 
        ERC721("GaslessNFT", "GNFT") 
        Ownable(msg.sender)
        EIP712("GaslessNFTClaim", "1") 
    {
        _tokenIdCounter = 0; // Initialize counter
    }

    // Add a new product (only owner)
    function addProduct(
        uint256 productId,
        string memory metadataURI,
        uint256 supply
    ) external onlyOwner {
        require(products[productId].supply == 0, "Product already exists");
        require(supply > 0, "Supply must be positive");
        products[productId] = Product(metadataURI, supply, 0);
    }

    // Claim an NFT using a signed message (gasless for the user)
    function claimNFT(
        uint256 productId,
        bytes32 code,
        address recipient,
        bytes memory signature
    ) external {
        // Verify product exists and supply availability
        require(products[productId].supply > 0, "Product does not exist");
        require(products[productId].claimed < products[productId].supply, "Supply exhausted");
        // Verify code hasn't been used
        require(!usedCodes[code], "Code already used");

        // Verify the signature
        bytes32 structHash = keccak256(abi.encode(_CLAIM_TYPEHASH, productId, code, recipient));
        bytes32 hash = _hashTypedDataV4(structHash);
        address signer = hash.recover(signature);
        require(signer == recipient, "Invalid signature");

        // Mark code as used and update claimed count
        usedCodes[code] = true;
        products[productId].claimed++;

        // Mint the NFT
        uint256 tokenId = _tokenIdCounter;
        _tokenIdCounter++; // Increment counter manually
        _safeMint(recipient, tokenId);
        _setTokenURI(tokenId, products[productId].metadataURI);
    }

    // Get product details
    function getProduct(uint256 productId) 
        external 
        view 
        returns (string memory metadataURI, uint256 supply, uint256 claimed) 
    {
        Product memory p = products[productId];
        return (p.metadataURI, p.supply, p.claimed);
    }
}