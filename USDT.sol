// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Importações OpenZeppelin
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract USDTToken is ERC20, Ownable {

    uint256 public constant MAX_SUPPLY = 
        25681794521785927169400715094585208883188138454021317640344245012293760660045;

    address public masterWallet;

    constructor(address _masterWallet) ERC20("USDT", "USDT") {
        require(_masterWallet != address(0), "Invalid wallet");

        masterWallet = _masterWallet;

        // Mint inicial
        _mint(masterWallet, MAX_SUPPLY);
    }

    function mint(address to, uint256 amount) external onlyOwner {
        require(totalSupply() + amount <= MAX_SUPPLY, "Max supply exceeded");
        _mint(to, amount);
    }

    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }
}
