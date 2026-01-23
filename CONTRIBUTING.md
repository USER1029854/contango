# Contributing to Contango Protocol V2

Thank you for your interest in contributing to Contango Protocol V2! This document provides guidelines and information for contributors.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Workflow](#development-workflow)
- [Code Style Guidelines](#code-style-guidelines)
- [Testing Guidelines](#testing-guidelines)
- [Pull Request Process](#pull-request-process)
- [License](#license)

## Code of Conduct

Please be respectful and constructive in all interactions. We are committed to providing a welcoming and inclusive environment for all contributors.

## Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/YOUR_USERNAME/core-v2.git
   cd core-v2
   ```
3. **Install dependencies**:
   ```bash
   forge install
   ```
4. **Set up environment variables** by creating a `.env` file (see README.md for required variables)

## Development Workflow

1. Create a new branch from `main`:
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/your-bug-fix
   ```

2. Make your changes following the code style guidelines

3. Test your changes:
   ```bash
   forge test
   ```

4. Format your code:
   ```bash
   forge fmt
   ```

5. Commit your changes with a descriptive message:
   ```bash
   git commit -m "feat: add new feature description"
   # or
   git commit -m "fix: resolve bug description"
   ```

6. Push to your fork and create a Pull Request

## Code Style Guidelines

### Solidity

- **License Headers**: Use `// SPDX-License-Identifier: <LICENSE>` format with a space after `//`
  - Production code: `BUSL-1.1`
  - Libraries/Interfaces: `MIT`
  - Test files: `Unlicense` or `BUSL-1.1`

- **NatSpec Comments**: All public and external functions should have NatSpec documentation:
  ```solidity
  /// @notice Brief description of what the function does
  /// @param paramName Description of the parameter
  /// @return Description of the return value
  function exampleFunction(uint256 paramName) external returns (uint256) {
      // implementation
  }
  ```

- **Error Definitions**: Custom errors should have descriptive names and include relevant parameters:
  ```solidity
  /// @notice Thrown when the sender is not the native token wrapper
  /// @param msgSender The address that attempted the call
  /// @param nativeToken The expected native token address
  error SenderIsNotNativeToken(address msgSender, address nativeToken);
  ```

- **Naming Conventions**:
  - Contracts: PascalCase (e.g., `ContangoLens`)
  - Functions: camelCase (e.g., `calculatePrice`)
  - Constants: SCREAMING_SNAKE_CASE (e.g., `MAX_FEE`)
  - Private/Internal variables: prefixed with underscore (e.g., `_balance`)

### File Organization

- Keep related functionality together
- One contract per file (with exceptions for tightly coupled contracts)
- Order contract elements: state variables, events, errors, modifiers, constructor, external functions, public functions, internal functions, private functions

## Testing Guidelines

- Write tests for all new functionality
- Use descriptive test function names: `test_FunctionName_Scenario_ExpectedResult`
- Include both positive and negative test cases
- Test edge cases and boundary conditions
- Aim for high code coverage

### Running Tests

```bash
# Run all tests
forge test

# Run specific test file
forge test --match-path test/core/Vault.t.sol

# Run specific test function
forge test --match-test testDeposit

# Run with verbosity
forge test -vvv

# Run with gas reporting
forge test --gas-report
```

## Pull Request Process

1. **Ensure your code compiles** without warnings
2. **All tests must pass**
3. **Code must be formatted** with `forge fmt`
4. **Update documentation** if you're changing functionality
5. **Write a clear PR description** explaining:
   - What changes were made
   - Why the changes were made
   - Any breaking changes
   - Related issues (use `Fixes #123` to auto-close issues)

### PR Title Format

Use conventional commit format:
- `feat: add new feature`
- `fix: resolve bug`
- `docs: update documentation`
- `refactor: code improvement without feature change`
- `test: add or update tests`
- `chore: maintenance tasks`

## Security

If you discover a security vulnerability, please do NOT open a public issue. Instead, email [security@contango.xyz](mailto:security@contango.xyz) with details.

## License

By contributing to this repository, you agree that your contributions will be licensed under the same license as the project (BSL 1.1, unless otherwise specified in the file header).

## Questions?

If you have questions about contributing, feel free to open a discussion on GitHub or reach out to the team.

Thank you for contributing to Contango Protocol V2! 🎉
