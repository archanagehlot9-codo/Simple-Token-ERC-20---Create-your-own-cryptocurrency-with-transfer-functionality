// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title SimpleToken
 * @dev Implementation of a basic ERC-20 token with core functionality
 * @author Your Name
 */
contract SimpleToken {
    // Token metadata
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 public totalSupply;
    
    // Owner of the contract
    address public owner;
    
    // Mapping to store balances
    mapping(address => uint256) public balanceOf;
    
    // Mapping to store allowances
    mapping(address => mapping(address => uint256)) public allowance;
    
    // Events as per ERC-20 standard
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    
    // Custom events
    event Mint(address indexed to, uint256 value);
    event Burn(address indexed from, uint256 value);
    
    // Modifier to restrict access to owner only
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    /**
     * @dev Constructor to initialize the token
     * @param _name Name of the token
     * @param _symbol Symbol of the token
     * @param _decimals Number of decimals
     * @param _initialSupply Initial supply of tokens (in smallest unit)
     */
    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _initialSupply
    ) {
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        totalSupply = _initialSupply * 10**_decimals;
        owner = msg.sender;
        
        // Assign all initial tokens to the contract deployer
        balanceOf[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }
    
    /**
     * @dev Core Function 1: Transfer tokens from sender to another address
     * @param _to Recipient address
     * @param _value Amount of tokens to transfer
     * @return success Boolean indicating success
     */
    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");
        
        // Update balances
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        
        // Emit transfer event
        emit Transfer(msg.sender, _to, _value);
        
        return true;
    }
    
    /**
     * @dev Core Function 2: Approve spender to spend tokens on behalf of owner
     * @param _spender Address to approve for spending
     * @param _value Amount of tokens to approve
     * @return success Boolean indicating success
     */
    function approve(address _spender, uint256 _value) public returns (bool success) {
        require(_spender != address(0), "Cannot approve zero address");
        
        // Set allowance
        allowance[msg.sender][_spender] = _value;
        
        // Emit approval event
        emit Approval(msg.sender, _spender, _value);
        
        return true;
    }
    
    /**
     * @dev Core Function 3: Transfer tokens from one address to another using allowance
     * @param _from Address to transfer from
     * @param _to Address to transfer to
     * @param _value Amount of tokens to transfer
     * @return success Boolean indicating success
     */
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        require(_from != address(0), "Cannot transfer from zero address");
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[_from] >= _value, "Insufficient balance");
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");
        
        // Update balances and allowance
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;
        allowance[_from][msg.sender] -= _value;
        
        // Emit transfer event
        emit Transfer(_from, _to, _value);
        
        return true;
    }
    
    /**
     * @dev Mint new tokens (only owner)
     * @param _to Address to mint tokens to
     * @param _value Amount of tokens to mint
     */
    function mint(address _to, uint256 _value) public onlyOwner {
        require(_to != address(0), "Cannot mint to zero address");
        
        totalSupply += _value;
        balanceOf[_to] += _value;
        
        emit Transfer(address(0), _to, _value);
        emit Mint(_to, _value);
    }
    
    /**
     * @dev Burn tokens from sender's balance
     * @param _value Amount of tokens to burn
     */
    function burn(uint256 _value) public {
        require(balanceOf[msg.sender] >= _value, "Insufficient balance to burn");
        
        balanceOf[msg.sender] -= _value;
        totalSupply -= _value;
        
        emit Transfer(msg.sender, address(0), _value);
        emit Burn(msg.sender, _value);
    }
    
    /**
     * @dev Get token balance of an address
     * @param _owner Address to check balance for
     * @return balance Token balance
     */
    function getBalance(address _owner) public view returns (uint256 balance) {
        return balanceOf[_owner];
    }
    
    /**
     * @dev Transfer ownership to a new address
     * @param _newOwner Address of the new owner
     */
    function transferOwnership(address _newOwner) public onlyOwner {
        require(_newOwner != address(0), "New owner cannot be zero address");
        owner = _newOwner;
    }
}
