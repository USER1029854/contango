// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;

/// @title IPauseable
/// @notice Interface for contracts that can be paused
interface IPauseable {

    /// @notice Returns whether the contract is currently paused
    /// @return True if the contract is paused, false otherwise
    function paused() external view returns (bool);

}
