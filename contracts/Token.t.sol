// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

import {Token} from "./Token.sol";
import {Test} from "forge-std/Test.sol";


contract TokenTest is Test {
    Token token;
    address owner;
    address user1;
    address user2;

    function setUp() public {
        token = new Token();
        owner = address(this);
        user1 = address(0x1);
        user2 = address(0x2);
    }

    function test_InitialSupply() public view {
        require(token.totalSupply() == 1000000 * (10 ** uint256(token.decimals())), "Initial supply should be 1,000,000 HTK");
        require(token.balances(owner) == token.totalSupply(), "Owner should have the entire initial supply");
    }

    function test_Transfer() public {
        uint256 amount = 100 * (10 ** uint256(token.decimals()));
        token.transfer(user1, amount);
        require(token.balances(user1) == amount, "User1 should receive the transferred amount");
        require(token.balances(owner) == token.totalSupply() - amount, "Owner's balance should decrease by the transferred amount");
    }

    function test_ApproveAndTransferFrom() public {
        uint256 amount = 50 * (10 ** uint256(token.decimals()));
        token.approve(user1, amount);
        vm.prank(user1);
        token.transferFrom(owner, user2, amount);
        require(token.balances(user2) == amount, "User2 should receive the transferred amount");
        require(token.allowance(owner, user1) == 0, "Allowance should be reduced after transfer");
    }

    function test_Mint() public {
        uint256 mintAmount = 200 * (10 ** uint256(token.decimals()));
        token.mint(user1, mintAmount);
        require(token.balances(user1) == mintAmount, "User1 should receive the minted amount");
        require(token.totalSupply() == 1000000 * (10 ** uint256(token.decimals())) + mintAmount, "Total supply should increase by minted amount");
    }   
}