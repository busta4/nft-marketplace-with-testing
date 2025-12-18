// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Ownable} from "openzeppelin/contracts/access/Ownable.sol";
import {IERC721} from "openzeppelin/contracts/token/ERC721/IERC721.sol";

contract NFTMarketplace is Ownable(msg.sender) {
    struct Listing {
        address seller;
        address nftAddress;
        uint256 tokenId;
        uint256 price;
    }

    mapping(address nftAddress => mapping(uint256 tokenId => Listing)) listing;

    event NFTListed(
        address indexed seller,
        address indexed nftAddress,
        uint256 indexed tokenId,
        uint256 price
    );
    event NFTCancelled(
        address indexed seller,
        address indexed nftAddress,
        uint256 indexed tokenId
    );

    constructor() {}

    // List NFTs
    function listNFT(
        address _nftAddress,
        uint256 _tokenId,
        uint256 _price
    ) external {
        require(_price > 0, "Price can not be 0");
        // is owner?
        address _owner = IERC721(_nftAddress).ownerOf(_tokenId);
        require(_owner == msg.sender, "You are not the owner of the NFT");

        Listing memory _listing = Listing({
            seller: msg.sender,
            nftAddress: _nftAddress,
            tokenId: _tokenId,
            price: _price
        });

        listing[_nftAddress][_tokenId] = _listing;

        emit NFTListed(msg.sender, _nftAddress, _tokenId, _price);
    }

    // Buy NFTs

    // Cancel List
    function cancelList(address _nftAddress, uint256 _tokenId) external {
        Listing memory _listing = listing[_nftAddress][_tokenId];
        require(_listing.seller == msg.sender, "You are not the listing owner");

        delete listing[_nftAddress][_tokenId];

        emit NFTCancelled(msg.sender, _nftAddress, _tokenId);
    }
}
