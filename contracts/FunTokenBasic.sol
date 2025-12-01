// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FunTokenBasic is ERC20, Ownable {
    string private _randSym;
    string[] private pool = ["WOW","LOL","BZZ","POW","BOOM","GGG","MEW","POP","RKT","LZR"];

    constructor(uint256 supply)
        ERC20("FunTokenBasic", _pick())
        Ownable(msg.sender)
    {
        _mint(msg.sender, supply * 10 ** decimals());
        _randSym = symbol();
    }

    function _pick() internal view returns (string memory) {
        uint256 r = uint256(keccak256(abi.encodePacked(block.timestamp,msg.sender,block.prevrandao)));
        return pool[r % pool.length];
    }

    function randomSymbol() external view returns (string memory) {
        return _randSym;
    }
}
