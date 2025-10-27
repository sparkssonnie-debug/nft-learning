//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//Imports
import {Test, console2} from "forge-std/Test.sol";
import {MoodNFT} from "../src/MoodNFT.sol";
import {DeployMoodNFT} from "../script/DeployMoodNFT.s.sol";

contract MoodNFTTest is Test {
    MoodNFT moodNft;
    DeployMoodNFT deployer;
    string happySvg;
    string sadSvg;
    address public USER = makeAddr("user");

    function setUp() public {
        deployer = new DeployMoodNFT();
        moodNft = deployer.run();
    }

    function testConvertSvgToImageURI() public {
        happySvg = vm.readFile("./img/happy.svg");
        sadSvg = vm.readFile("./img/sad.svg");
        string memory happyImageUri = deployer.svgToImageURI(happySvg);
        string memory sadImageUri = deployer.svgToImageURI(sadSvg);
        console2.log(happyImageUri);
        console2.log(sadImageUri);
    }

    function testMintNft() public {
        vm.prank(USER);
        moodNft.mintNft();
        string memory tokenUri = moodNft.tokenURI(0);
        console2.log(tokenUri);
    }

    function testTokenURI() public {
        vm.prank(USER);
        moodNft.mintNft();
        console2.log(moodNft.tokenURI(0));
    }

    function testFlipMood() public {
        //Flips mood to sad
        vm.startPrank(USER);
        moodNft.mintNft();
        string memory beforeFlip = moodNft.tokenURI(0);
        moodNft.flipMood(0);
        string memory afterFlip = moodNft.tokenURI(0);
        vm.stopPrank();
        assert(keccak256(abi.encodePacked(beforeFlip)) != keccak256(abi.encodePacked(afterFlip)));
    }
}
