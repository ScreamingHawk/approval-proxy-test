// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IERC20} from "forge-std/interfaces/IERC20.sol";
import {IApprovalProxy} from "./IApprovalProxy.sol";

/// @title ApprovalProxy
/// @author Michael Standen
/// @notice A centralised contract for managing approvals for multiple contracts
/// @dev This contract assumes allowlist contracts are trusted to not abuse the proxy
contract ApprovalProxy is IApprovalProxy {
    /// @notice Mapping of allowed contracts
    mapping(address => bool) public allowed;

    /// @notice Thrown when the caller is not in the allowlist
    error NotInAllowlist(address caller);

    /// @notice Thrown when the transfer fails
    error TransferFailed();

    /// @notice Constructor
    /// @param allowlist The list of allowed contracts
    constructor(address[] memory allowlist) {
        for (uint256 i = 0; i < allowlist.length; i++) {
            allowed[allowlist[i]] = true;
        }
    }

    /// @notice Uses approval to transfer tokens from one address to another
    /// @param token The token to transfer
    /// @param owner The owner of the tokens
    /// @param recipient The recipient of the tokens
    /// @param amount The amount of tokens to transfer
    function useApproval(address token, address owner, address recipient, uint256 amount) external {
        address caller = msg.sender;
        if (!allowed[caller]) {
            revert NotInAllowlist(caller);
        }
        bool success = IERC20(token).transferFrom(owner, recipient, amount);
        if (!success) {
            revert TransferFailed();
        }
    }
}
