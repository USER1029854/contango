// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Errors
/// @notice Common error definitions used across the Contango protocol

/// @notice Thrown when a function is called by an address other than the native token wrapper (WETH)
/// @param msgSender The address that attempted the call
/// @param nativeToken The expected native token wrapper address
error SenderIsNotNativeToken(address msgSender, address nativeToken);

/// @notice Thrown when an unauthorized address attempts to perform a restricted action
/// @param msgSender The address that attempted the unauthorized action
error Unauthorised(address msgSender);

/// @notice Thrown when an operation is not supported in the current context
error UnsupportedOperation();
