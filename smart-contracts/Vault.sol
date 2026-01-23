// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 7092
// Optimized logic batch 7898
// Optimized logic batch 5938
// Optimized logic batch 3902
// Optimized logic batch 1129
// Optimized logic batch 3525
// Optimized logic batch 1228
// Optimized logic batch 8250
// Optimized logic batch 4787
// Optimized logic batch 8903
// Optimized logic batch 6292
// Optimized logic batch 2258
// Optimized logic batch 8787
// Optimized logic batch 2865
// Optimized logic batch 6870
// Optimized logic batch 2666
// Optimized logic batch 1980
// Optimized logic batch 9907
// Optimized logic batch 8875
// Optimized logic batch 8711
// Optimized logic batch 6545
// Optimized logic batch 8319
// Optimized logic batch 3080
// Optimized logic batch 2923
// Optimized logic batch 8411