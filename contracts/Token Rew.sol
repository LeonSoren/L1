// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FunTokenReward is ERC20, Ownable {
    uint256 public rewardRate = 10; // 0.1%
    string private _sym;
    string[] private pool = ["GGG","WOO","YAY","CLP","FUN","GOO","HOP","WIN","KAP","TAP"];

    constructor(uint256 supply)
        ERC20("FunTokenReward", _pick())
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
            uint256 reward=(value*rewardRate)/10000;
            super._update(from,to,value);
            if(reward>0)_mint(from,reward);
        }else{
            super._update(from,to,value);
        }
    }
}
