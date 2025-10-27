//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//Imports
import {Test} from "forge-std/Test.sol";
import {BasicNFT} from "../src/BasicNFT.sol";
import {DeployBasicNFT} from "../script/DeployBasicNFT.s.sol";

contract BasicNFTTest is Test {
    BasicNFT basicNft;
    DeployBasicNFT deployer;
    address public USER = makeAddr("user");
    string public constant TOKEN_URI =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    function setUp() external {
        deployer = new DeployBasicNFT();
        basicNft = deployer.run();
    }

    function testNameAndSymbolAreCorrect() public view {
        assert(keccak256(abi.encodePacked(basicNft.name())) == keccak256(abi.encodePacked("Dogie")));
        assert(keccak256(abi.encodePacked(basicNft.symbol())) == keccak256(abi.encodePacked("DOG")));
    }

    function testCanMintAndGetTokenURI() public {
        vm.prank(USER);
        basicNft.mintNft(TOKEN_URI);
        string memory returnedTokenURI = basicNft.tokenURI(0);
        assert(keccak256(abi.encodePacked(returnedTokenURI)) == keccak256(abi.encodePacked(TOKEN_URI)));
    }

    function testTokenCounterIncremented() public {
        vm.prank(USER);
        basicNft.mintNft(TOKEN_URI);
        uint256 tokenCounter = basicNft.getTokenCounter();
        assert(tokenCounter == 1);
    }
}
