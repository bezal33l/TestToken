//// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {IERC20}   from "./IERC20.sol";

contract TestToken {
    //token details
    string public name;
    string public symbol;
    uint256 public decimals;
    uint256 public totalSupply;

    //deployer address
    address public tokenOwner;

    //balances and allowance
    mapping(address => uint256) private balanceOf;
    mapping(address =>mapping(address => uint256)) private allowances;

    

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event Burn(address indexed from, uint256 value);

    // Modifier to restrict access
    modifier onlyOwner() {
        require(msg.sender == tokenOwner, "Not owner");
        _;
    }

    constructor(string memory _name, string memory _symbol, uint256 _decimals, uint256 _initialSupply){
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        tokenOwner = msg.sender;
        
        totalSupply = _initialSupply;
        balanceOf[msg.sender] = _initialSupply;
        
        

        // Emit a Transfer event from the zero address (represents minting)
        emit Transfer(address(0), msg.sender, _initialSupply);
    }

    function _totalSupply() public view returns (uint256) {
        return totalSupply;
    }


    function transfer(address _to, uint256 _value)public returns(bool){

        require(_to != address(0), "Cannot transfer to zero address");

        require(balanceOf[msg.sender] >= _value, "Insufficient balance");

        balanceOf[msg.sender] -= _value;

        balanceOf[_to] += _value;

        emit Transfer(msg.sender, _to, _value);

        return true;
    }

    function approve(address _spender, uint256 _value) public returns(bool){
        require(_spender != address(0), "Cannot approve zero address");

        allowances[msg.sender][_spender] = _value;

        emit Approval(msg.sender, _spender, _value);
        
        return true;
    }

    function transferFrom( address _from, address _to, uint256 _value) public returns (bool success){
        require(_to != address(0), "Cannot send to zero address");

        require(balanceOf[_from] >= _value, "Insufficient balance");

        require(allowances[_from][msg.sender] >= _value, "Insufficient allowance");

        balanceOf[_from] -= _value;

        balanceOf[_to] += _value;

        allowances[_from][msg.sender] -= _value;

        return true;
    }

    function burn(uint256 _value) external onlyOwner() returns (bool success){
        require(balanceOf[msg.sender] >= _value, "Insufficient balance to burn");

        balanceOf[msg.sender] -= _value;

        totalSupply -= _value;

        emit Transfer(msg.sender, address(0), _value);

        emit Burn(msg.sender, _value);

        return true;
    }

}