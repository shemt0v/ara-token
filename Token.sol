// SPDX-License-Identifier: MIT
pragma solidity 0.8.4;

contract Token {
    uint public totalSupply = 1000 * (10 ** 18);
    string public name = "Bratan";
    string public symbol = "ARA";
    uint8 public decimals = 18;

    mapping(address => uint256) balances;

    function balanceOf(address addr) external view returns (uint) { 
        return balances[addr];
    }

    constructor() {
        balances[msg.sender] = totalSupply;
    }

    function transfer(address _to, uint _value) public returns (bool){
        require(balances[msg.sender] >= _value, "Not enough");
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    event Transfer(address _sender, address _recipient, uint256 _value);
}
