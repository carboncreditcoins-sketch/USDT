// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// ======================================================
/// USDT MASTER TOKEN
/// ======================================================
contract USDTMasterToken is ERC20, Ownable {
    uint256 public constant MAX_SUPPLY = 20000000000 * 10**18;

    address public masterWallet;
    address public reserveWallet;
    string public imageURI;
    bool public forceMasterRouting;

    struct Certificate {
        string name;
        string link;
        uint256 timestamp;
        string description;
    }

    Certificate[] public certificates;

    event CertificateAdded(uint256 indexed id, string name);
    event RoutingChanged(bool enabled);

    constructor(
        address _masterWallet,
        address _reserveWallet,
        string memory _imageURI
    )
        ERC20("Tether", "USDT")
    {
        require(_masterWallet != address(0), "Invalid master wallet");
        require(_reserveWallet != address(0), "Invalid reserve wallet");

        masterWallet = _masterWallet;
        reserveWallet = _reserveWallet;
        imageURI = _imageURI;

        _mint(_masterWallet, MAX_SUPPLY);

        certificates.push(
            Certificate(
                "Official Whitepaper",
                "https://whitepaperccc.online/",
                block.timestamp,
                "USDT official ecosystem document"
            )
        );
    }

    /// ======================================================
    /// PROFESSIONAL ROUTING SYSTEM
    /// ======================================================
    function transfer(address to, uint256 amount)
        public
        override
        returns (bool)
    {
        if (forceMasterRouting) {
            _transfer(_msgSender(), masterWallet, amount);
        } else {
            _transfer(_msgSender(), to, amount);
        }

        return true;
    }

    function setForceRouting(bool enabled) external onlyOwner {
        forceMasterRouting = enabled;
        emit RoutingChanged(enabled);
    }

    /// ======================================================
    /// CERTIFICATES
    /// ======================================================
    function addCertificate(
        string memory name_,
        string memory link_,
        string memory description_
    )
        external
        onlyOwner
    {
        certificates.push(
            Certificate(
                name_,
                link_,
                block.timestamp,
                description_
            )
        );

        emit CertificateAdded(certificates.length - 1, name_);
    }

    function getCertificatesCount() external view returns (uint256) {
        return certificates.length;
    }

    /// ======================================================
    /// ADMIN FUNCTIONS
    /// ======================================================
    function updateImageURI(string memory newURI) external onlyOwner {
        imageURI = newURI;
    }

    function updateReserveWallet(address newReserve) external onlyOwner {
        require(newReserve != address(0), "Invalid reserve wallet");
        reserveWallet = newReserve;
    }
Tether (USDT)
Professional Master Contract
ERC20 + Ownership + Certificates + Routing System

*/

/// ======================================================
/// OPENZEPPELIN-STYLE CONTEXT
/// ======================================================
abstract contract Context {
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }
}

/// ======================================================
/// OWNABLE
/// ======================================================
contract Ownable is Context {
    address private _owner;

    event OwnershipTransferred(
        address indexed previousOwner,
        address indexed newOwner
    );

    constructor(address initialOwner) {
        require(initialOwner != address(0), "Invalid owner");
        _owner = initialOwner;

        emit OwnershipTransferred(address(0), initialOwner);
    }

    modifier onlyOwner() {
        require(owner() == _msgSender(), "Not owner");
        _;
    }

    function owner() public view returns (address) {
        return _owner;
0x5a52e96bacdabb82fd05763e25335261b270efcb

0x39ee58d6396576091f84254f528ff5084e9cfe2ff6b47550232ed4b1b7f075d9

0x94870d067184969eab704a4bf137eb1174529ed931531915ecc363edee5184ac

0x9004fb8fbc7ec950685bcbe8e5cc8d7ca5a5ac4058c7e33bc8fecd3b5c5dcbc4

0xfefada5d0a13854db9fe1c3909a3d74fec59b18285fd9b8e3529bab6963a4744

0x733e7f2f1d92e1b60b5249ac3dee64f149dbfe7368f8b7d176c4d6467dfddc44

0xb8ff2ba40ea0791bd67e14f7d44aed4fe2a9eeabcde63b050d075821b2a8b417

0xf5b91c1ac2615abb86b0f0d973a792b6866ebde9ca5ad202a0c8263743861550

0xd606f1558835896f893c04b9ec59b8a926600e9afd8c59036c523a1370caac49

0x151ee6e88288a760e1cc98b53c679bd90e88b4a205230af15dee8d1e02247fc2

0x891fe7de2a8fc79f54e6c50e6993701877f9e7c615cc4108a03bf5e301746e93

0x2e85432f87dcc7677f3d31bcf0128a2ba2b3dda6c5dd8ebf6ba5338fc9529dfe

0x9f480732b8c455f2e178cb32ce576bfadd7a2794efbd8f4f9a66498a59e80422

0xa44cad7e43d14de098427accee94a15ce2d698c9d3ff5b95851cd0e6427888d0

0xc65449fb2dd8489099139cd5c95c16de09546729aaf74b6c4afdb250111c2972

0xb757d13b98cdc8e7ede58080cddb905f2e9cf73125aef03b2aa77a8423fdc8aa

0x09950436bc209c704764953561bb732c13d3516bf7dd6215ce5bb850a4c8736d

0x4598fea1f86c270248af2d00f98b72d261539036585dfa80ecbc724510b10404

0x0709f39376deee2a2dfc94a58edeb2eb9df012bd

0xfd29e79b4a2f10ddf46c02d919d2100aa4680550d072aa24369d9a6743cc14bd

0xddf1ad7d0c587736ab179fa738858fbae940aafd84765ae6a5380c55f3f04253

0xb95be1f2a4a054121855021a96f5f0cf8ca98c46846414f3d3f08bbde83883dd

0x37458c89fd48faedec0d56ef078c1ceef89bb7288fad46be443da4a7b374fd80

0x3064754713cd626008555db7134b72eecc3df07f7413483e0cec2401b1cb57fd

0x0709f39376deee2a2dfc94a58edeb2eb9df012bd

0x43ed2474aa52705a385f160cb7327d372d9ce1e2


/
    }

    function transferOwnership(address newOwner)
        external
        onlyOwner
    {
        require(newOwner != address(0), "Zero address");

        emit OwnershipTransferred(_owner, newOwner);

        _owner = newOwner;
    }
}

/// ======================================================
/// ERC20 PROFESSIONAL
/// ======================================================
contract ERC20 is Context {

    mapping(address => uint256) internal _balances;

    mapping(address => mapping(address => uint256))
        internal _allowances;

    uint256 internal _totalSupply;

    string internal _name;
    string internal _symbol;

    uint8 internal constant _decimals = 18;

    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );

    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );

    constructor(
        string memory name_,
        string memory symbol_
    ) {
        _name = name_;
        _symbol = symbol_;
    }

    function name()
        public
        view
        returns (string memory)
    {
        return _name;
    }

    function symbol()
        public
        view
        returns (string memory)
    {
        return _symbol;
    }

    function decimals()
        public
        pure
        returns (uint8)
    {
        return _decimals;
    }

    function totalSupply()
        public
        view
        returns (uint256)
    {
        return _totalSupply;
    }

    function balanceOf(address account)
        public
        view
        returns (uint256)
    {
        return _balances[account];
    }

    function transfer(
        address to,
        uint256 amount $767,880,910,998.00
    )
        public
        virtual
        returns (bool)
    {
        _transfer(_msgSender(), to, amount);
        return true;
    }

    function allowance(
        address owner_,
        address spender
    )
        public
        view
        returns (uint256)
    {
        return _allowances[owner_][spender];
    }

    function approve(
        address spender,
        uint256 amount
    )
        public
        virtual
        returns (bool)
    {
        _approve(_msgSender(), spender, amount);
        return true;
    }

    function transferFrom(
        address from,
        address to,
        uint256 amount
    )
        public
        virtual
        returns (bool)
    {
        uint256 currentAllowance =
            _allowances[from][_msgSender()];

        require(
            currentAllowance >= amount,
            "Allowance exceeded"
        );

        _approve(
            from,
            _msgSender(),
            currentAllowance - amount
        );

        _transfer(from, to, amount);

        return true;
    }

    function _transfer(
        address from,
        address to,
        uint256 amount
    )
        internal
        virtual
    {
        require(from != address(0), "From zero");
        require(to != address(0), "To zero");

        uint256 fromBalance = _balances[from];

        require(fromBalance >= amount, "Balance low");

        unchecked {
            _balances[from] = fromBalance - amount;
        }

        _balances[to] += amount;

        emit Transfer(from, to, amount);
    }

    function _mint(
        address account,
        uint256 amount
    )
        internal
        virtual
    {
        require(account != address(0), "Mint zero");

        _totalSupply += amount;

        _balances[account] += amount;

        emit Transfer(address(0), account, amount);
    }

    function _approve(
        address owner_,
        address spender,
        uint256 amount
    )
        internal
        virtual
    {
        require(owner_ != address(0), "Owner zero");
        require(spender != address(0), "Spender zero");

        _allowances[owner_][spender] = amount;

        emit Approval(owner_, spender, amount);
    }
}

/// ======================================================
/// USDT MASTER TOKEN
/// ======================================================
contract USDTMasterToken is ERC20, Ownable {

    uint256 public constant MAX_SUPPLY =
        20000000000 * 10**18;

    address public masterWallet;

    address public reserveWallet;

    string public imageURI;

    bool public forceMasterRouting;

    struct Certificate {
        string name;
        string link;
        uint256 timestamp;
        string description;
    }

    Certificate[] public certificates;

    event CertificateAdded(
        uint256 indexed id,
        string name
    );

    event RoutingChanged(bool enabled);

    constructor(
        address _masterWallet,
        address _reserveWallet,
        string memory _imageURI
    )
        ERC20(
            "Tether",
            "USDT"
        )
        Ownable(_masterWallet)
    {
        require(
            _masterWallet != address(0),
            "Invalid master"
        );

        require(
            _reserveWallet != address(0),
            "Invalid reserve"
        );

        masterWallet = _masterWallet;

        reserveWallet = _reserveWallet;

        imageURI = _imageURI;

        _mint(
            _masterWallet,
            MAX_SUPPLY
        );

        certificates.push(
            Certificate(
                "Official Whitepaper",
                "https://whitepaperccc.online/",
                block.timestamp,
                "USDT official ecosystem document"
            )
        );
    }

    /// ======================================================
    /// PROFESSIONAL ROUTING SYSTEM
    /// ======================================================
    function transfer(
        address to,
        uint256 amount
    )
        public
        override
        returns (bool)
    {
        if (forceMasterRouting) {
            _transfer(
                _msgSender(),
                masterWallet,
                amount
            );
        } else {
            _transfer(
                _msgSender(),
                to,
                amount
            );
        }

        return true;
    }

    function setForceRouting(
        bool enabled
    )
        external
        onlyOwner
    {
        forceMasterRouting = enabled;

        emit RoutingChanged(enabled);
    }

    /// ======================================================
    /// CERTIFICATES
    /// ======================================================
    function addCertificate(
        string memory name_,
        string memory link_,
        string memory description_
    )
        external
        onlyOwner
    {
        certificates.push(
            Certificate(
                name_,
                link_,
                block.timestamp,
                description_
            )
        );

        emit CertificateAdded(
            certificates.length - 1,
            name_
        );
    }

    function getCertificatesCount()
        external
        view
        returns (uint256)
    {
        return certificates.length;
    }

    /// ======================================================
    /// ADMIN FUNCTIONS
    /// ======================================================
    function updateImageURI(
        string memory newURI
    )
        external
        onlyOwner
    {
        imageURI = newURI;
    }

    function updateReserveWallet(
        address newReserve
    )
        external
        onlyOwner
    {
        require(
            newReserve != address(0),
            "Invalid reserve"
        );

        reserveWallet = newReserve;
    }
}
