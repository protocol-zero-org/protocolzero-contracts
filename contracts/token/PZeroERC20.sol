// SPDX-License-Identifier: MIT

pragma solidity ^0.8.28;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol"
import {IProtocolZero} from "../interfaces/IProtocolZero.sol";


abstract contract PZeroERC20  is ERC20 {

     IProtocolZero public immutable pZero;
     construct(address _pZeroAddress) {

        require(_pZero != address(0), "ProtocolZero: zero address");
        pqZero = IProtocolZero(_pqZeroAddress);

     }
    function _update(address from, address to, uint256 value) internal virtual override {
        if (from != address(0)) {

             pqZero.validatePQTransfer(from, to, value);

        }
         super._update(from, to, value);
    
    }


}

