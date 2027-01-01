// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.28;

import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {ERC20Upgradeable} from "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol";
import {IProtocolZero} from "../interfaces/IProtocolZero.sol";


abstract contract PZeroERC20Upgradeable is Initializable, ERC20Upgradeable {


    IProtocolZero public pZero; 

    function __PZeroERC20Upgradable_init(address _pZero) internal onlyInitializing {
        require(_pZero != address(0), "ProtocolZero: address error");
        pZero = IProtocolZero(_pZero);
    }

    function _update(address from, address to, uint256 value) internal virtual override {
        if (from != address(0)) {
            pZero.validatePQTransfer(from, to, value);
        }
        super._update(from, to, value);
    }
}

