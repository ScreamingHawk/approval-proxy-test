// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

/// @title IApprovalProxy
/// @author Michael Standen
/// @notice A centralised contract for managing approvals for multiple contracts
interface IApprovalProxy {
    /// @notice Checks if a caller is allowed to use the proxy
    /// @param caller The caller to check
    /// @return allowed True if the caller is allowed, false otherwise
    function allowed(address caller) external view returns (bool allowed);

    /// @notice Uses approval to transfer tokens from one address to another
    /// @param token The token to transfer
    /// @param owner The owner of the tokens
    /// @param recipient The recipient of the tokens
    /// @param amount The amount of tokens to transfer
    function useApproval(address token, address owner, address recipient, uint256 amount) external;
}
