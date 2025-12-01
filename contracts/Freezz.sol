// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FunTokenFreeze is ERC20, Ownable {
    mapping(address=>bool) public frozen;
    string private _sym;
    string[] private pool = ["ICE","FRZ","COO","SLD","WTF","BRR","GLC","OMG","BRR","IC3"];

    constructor(uint256 supply)
        ERC20("FunTokenFreeze", _pick())
        Ownable(msg.sender)
    {
        _mint(msg.sender, supply * 10 ** decimals());
        _sym = symbol();
    }

    function _pick() internal view returns (string memory) {
        uint256 r = uint256(keccak256(abi.encodePacked(block.timestamp,msg.sender,block.prevrandao)));
        return pool[r % pool.length];
    }

    function freeze(address user,bool status) external onlyOwner {
        frozen[user]=status;
    }

    function _update(address from,address to,uint256 value) internal override {
        require(!frozen[from]&&!frozen[to],"Frozen!");
        super._update(from,to,value);
    }
}
