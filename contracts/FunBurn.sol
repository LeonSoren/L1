// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FunTokenBurn is ERC20, Ownable {
    uint256 public burnRate = 100; // 1%
    string private _sym;
    string[] private pool = ["HOT","ASH","FIR","BLZ","FLM","SPK","SMK","BUR","RED","BBQ"];

    constructor(uint256 supply)
        ERC20("FunTokenBurn", _pick())
        Ownable(msg.sender)
    {
        _mint(msg.sender, supply * 10 ** decimals());
        _sym = symbol();
    }

    function _pick() internal view returns (string memory) {
        uint256 r = uint256(keccak256(abi.encodePacked(block.timestamp,msg.sender,block.prevrandao)));
        return pool[r % pool.length];
    }

    function _update(address from,address to,uint256 value) internal override {
        if(from!=address(0)&&to!=address(0)){
            uint256 burn=(value*burnRate)/10000;
            uint256 send=value-burn;
            super._burn(from,burn);
            super._update(from,to,send);
        }else{
            super._update(from,to,value);
        }
    }
}
