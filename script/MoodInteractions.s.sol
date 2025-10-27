//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

//Imports
import {Script} from "forge-std/Script.sol";
import {MoodNFT} from "../src/MoodNFT.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

contract MintMoodNFT is Script {
    function run() external {
        address moodNftAddress = DevOpsTools.get_most_recent_deployment("MoodNFT", block.chainid);
        MoodNFT moodNft = MoodNFT(moodNftAddress);

        vm.startBroadcast();
        moodNft.mintNft();
        vm.stopBroadcast();
    }
}

contract FlipMoodNFT is Script {
    function run(uint256 tokenId) external {
        address moodNftAddress = DevOpsTools.get_most_recent_deployment("MoodNFT", block.chainid);
        MoodNFT moodNft = MoodNFT(moodNftAddress);

        vm.startBroadcast();
        moodNft.flipMood(tokenId);
        vm.stopBroadcast();
    }
}
