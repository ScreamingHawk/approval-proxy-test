// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {ERC20Mock} from "./mocks/ERC20Mock.sol";
import {ApprovalProxy} from "../src/ApprovalProxy.sol";
import {FundsReturn} from "../src/FundsReturn.sol";

contract FundsReturnTest is Test {
    ApprovalProxy public approvalProxy;
    FundsReturn public fundsReturn;
    ERC20Mock public token;

    function setUp() public {
        fundsReturn = new FundsReturn();

        address[] memory allowlist = new address[](1);
        allowlist[0] = address(fundsReturn);
        approvalProxy = new ApprovalProxy(allowlist);

        token = new ERC20Mock();
    }

    function test_returnFunds(address recipient, uint256 amount) public {
        token.mint(address(this), amount);
        token.approve(address(approvalProxy), amount);
        fundsReturn.returnFunds(address(approvalProxy), address(token), address(this), recipient, amount);
        assertEq(token.balanceOf(address(this)), 0);
        assertEq(token.balanceOf(address(fundsReturn)), 0);
        assertEq(token.balanceOf(recipient), amount);
    }
}
