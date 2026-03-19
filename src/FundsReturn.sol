// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IApprovalProxy} from "./IApprovalProxy.sol";

/// @title FundsReturn
/// @author Michael Standen
/// @notice A contract for returning funds to a recipient
/// @dev This contract is INSECURE!!! Do not use it in production!!!
contract FundsReturn {
    /// @notice Returns funds to a recipient
    /// @param approvalProxy The approval proxy to use
    /// @param token The token to transfer
    /// @param owner The owner of the tokens
    /// @param recipient The recipient of the tokens
    /// @param amount The amount of tokens to transfer
    function returnFunds(address approvalProxy, address token, address owner, address recipient, uint256 amount)
        public
    {
        IApprovalProxy(approvalProxy).useApproval(token, owner, recipient, amount);
    }
}
