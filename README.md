# `@protocolzero/contracts`

Post-Quantum (`ML-DSA-65`) asset protection hooks for ERC-20 tokens on **X Layer**.  
Protect your users' tokens against ECDSA key compromise and unauthorized transfers by routing `_update()` checks through the **ProtocolZero**.

---

## Installation

### Hardhat / npm
```bash
npm install @protocolzero/contracts @openzeppelin/contracts
```

### Upgradeable Projects
```bash
npm install @protocolzero/contracts @openzeppelin/contracts @openzeppelin/contracts-upgradeable
```


---

## Quickstart: Standard ERC-20 (`PZeroERC20`)

Inherit `PZeroERC20` and pass the deployed **ProtocolZero** address into its constructor. Every `transfer`, `transferFrom`, and `burn` will automatically verify post-quantum authorization if the sender has bound an `ML-DSA-65` key.

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {PZeroERC20} from "@protocolzero/contracts/token/PZeroERC20.sol";



contract MyQuantumToken is ERC20, PZeroERC20 {

    constructor(address _protocolZero)
        ERC20("My Quantum Token", "MQT")
        ERC20PQProtected(_protocolZero)
    {
        _mint(msg.sender, 1_000_000 * 10 ** decimals());
    }
}
```

---


## Quickstart: Upgradeable ERC-20 (`PZeroERC20Upgradeable`)

For UUPS or Transparent proxy tokens, inherit `PzeroERC20Upgradeable` and call `__PZeroERC20Upgradable_init(_protocolZero)` inside your `initialize` function.

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {ERC20Upgradeable} from "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import {UUPSUpgradeable} from "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import {PZeroERC20Upgradeable} from "@protocolzero/contracts/token/PZeroERC20Upgradeable.sol";

contract MyUpgradeableQuantumToken is Initializable , ERC20Upgradeable , OwnableUpgradeable, UUPSUpgradeable,PZeroERC20Upgradable {
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    function initialize(address initialOwner, address _protocolZero) public initializer {
        __ERC20_init("My Upgradeable Quantum Token", "MUQT");
        __PZeroERC20Upgradable_init(_protocolZero);
        __Ownable_init(initialOwner);

        _mint(initialOwner, 1_000_000 * 10 ** decimals());
    }

    function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}

    // Required by Solidity when combining ERC20Upgradeable & ERC20PQProtectedUpgradeable
    function _update(address from, address to, uint256 value)
        internal
        override(ERC20Upgradeable, PZeroERC20Upgradable)
    {
        super._update(from, to, value);
    }
}
```

---

## How It Works for Your Users

1. **Opt-In Protection:** Users who have **not** bound an `ML-DSA-65` key on ProtocolZero interact with your token normally—DEX swaps (Uniswap, PotatoSwap), bridges, and standard wallet transfers work with zero friction.
2. **Quantum Lock Enabled:** Once a user registers their `ML-DSA-65` public key hash on the **ProtocolZero Hub**, any `transfer`, `transferFrom`, or `burn` from their address automatically reverts unless authorized via a valid `ML-DSA-65` signature verified natively on **X Layer**.

---

# Deployment addresses coming soon
