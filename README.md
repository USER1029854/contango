# Contango Protocol V2

Contango V2 is a new way of building perpetual contracts on top of existing money markets. When a trader opens a position, the protocol borrows on a money market, swaps on the spot market, then lends back on the same money market. Join us at [contango.xyz](https://contango.xyz).

## Table of Contents

- [Warning](#warning)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Configuration](#configuration)
  - [Linting](#linting)
  - [Testing](#testing)
- [Supported Scenarios](#supported-scenarios)
- [Contributing](#contributing)
- [Bug Bounty](#bug-bounty)
- [License](#license)

## Warning

This code is provided as-is, with no guarantees of any kind.

## Architecture

Contango V2 operates by leveraging existing DeFi money markets to create synthetic perpetual positions:

1. **Opening a Long Position**: The protocol borrows the quote asset, swaps it for the base asset on spot markets, then lends the base asset back to the money market as collateral.

2. **Opening a Short Position**: The protocol borrows the base asset, swaps it for the quote asset, then lends the quote asset back as collateral.

3. **Closing a Position**: The reverse operations are performed to unwind the position.

### Core Components

- **Contango**: The main entry point for trading operations
- **Vault**: Manages user deposits and withdrawals
- **PositionNFT**: ERC-721 tokens representing user positions
- **Maestro**: Orchestrates complex multi-step operations
- **OrderManager**: Handles limit orders and stop-loss orders
- **MoneyMarkets**: Adapters for various DeFi lending protocols (Aave, Compound, etc.)

## Project Structure

```
core-v2/
├── src/
│   ├── core/           # Core protocol contracts (Contango, Vault, PositionNFT, Maestro)
│   ├── interfaces/     # Contract interfaces and data types
│   ├── libraries/      # Shared utility libraries
│   ├── moneymarkets/   # Money market adapters (Aave, Compound, Morpho, etc.)
│   ├── strategies/     # Strategy builders for complex operations
│   ├── token/          # Token-related contracts (TANGO, oTANGO)
│   ├── periphery/      # Peripheral helper contracts
│   ├── dependencies/   # External interface dependencies
│   └── utils/          # Utility contracts
├── test/               # Test files
├── script/             # Deployment and utility scripts
├── audit/              # Audit reports
└── lib/                # External dependencies (git submodules)
```

## Getting Started

### Prerequisites

- [Foundry](https://getfoundry.sh/) - Smart contract development toolchain
- Git
- Node.js (optional, for additional tooling)

### Installation

Clone the repository and install dependencies:

```bash
git clone https://github.com/contango-xyz/core-v2.git
cd core-v2
forge install
```

### Configuration

Create an `.env` file in the root directory with the following RPC URLs:

```env
MAINNET_URL=<your mainnet rpc url>
ARBITRUM_URL=<your arbitrum rpc url>
OPTIMISM_URL=<your optimism rpc url>
POLYGON_URL=<your polygon rpc url>
```

### Linting

Format the codebase using Foundry's formatter:

```bash
forge fmt
```

### Testing

Compile and test the smart contracts:

```bash
forge test
```

To run tests with verbosity:

```bash
forge test -vvv
```

To run a specific test:

```bash
forge test --match-test testFunctionName
```

## Supported Scenarios

All supported scenarios when creating/modifying/closing a position are documented in [this spreadsheet](https://docs.google.com/spreadsheets/d/1uLRNJOn3uy2PR5H2QJ-X8unBRVCu1Ra51ojMjylPH90/edit#gid=0) along with corresponding [tests](./test/core/functional/AbstractPositionLifeCycle.ft.t.sol).

## Contributing

We welcome contributions to Contango Protocol V2! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Ensure all tests pass (`forge test`)
5. Format your code (`forge fmt`)
6. Commit your changes (`git commit -m 'Add amazing feature'`)
7. Push to your branch (`git push origin feature/amazing-feature`)
8. Open a Pull Request

### Code Style

- Follow Solidity style guide conventions
- Use NatSpec comments for public/external functions
- Ensure consistent license headers across files
- Write comprehensive tests for new functionality

## Bug Bounty

Contango is not offering bounties for bugs disclosed whilst our audits are in place, but if you wish to report a bug, please do so at [security@contango.xyz](mailto:security@contango.xyz). Please include full details of the vulnerability and steps/code to reproduce. We ask that you permit us time to review and remediate any findings before public disclosure.

## License

Unless the opposite is explicitly stated on the file header, all files in this repository are released under the [BSL 1.1](https://github.com/contango-xyz/core-v2/blob/master/LICENSE.md) license.
