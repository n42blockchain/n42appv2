// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

/// Single-label .n42 names. The owner is always the payment recipient.
contract N42Registry {
    struct Lease {
        address owner;
        uint256 expires;
    }

    uint256 public constant GRACE = 90 days;
    mapping(string => Lease) public leases;
    address payable public treasury;
    uint256 private currentFee;
    uint256 public nextFee;
    uint256 public changeAt;
    mapping(address => string) private names;
    mapping(address => mapping(bytes32 => uint256)) private readyAt;

    event Transfer(string label, address indexed from, address indexed to);
    event PrimaryChanged(address indexed owner, string label);

    event ExpiryChanged(string label, uint256 expires);
    event FeeScheduled(uint256 fee, uint256 effectiveAt);
    event Withdrawal(uint256 amount);

    constructor(address payable recipient, uint256 initialFee) {
        require(recipient != address(0) && initialFee > 0 && initialFee <= type(uint128).max, "configuration");
        treasury = recipient;
        currentFee = initialFee;
    }

    function baseFee() public view returns (uint256) {
        return changeAt != 0 && block.timestamp >= changeAt ? nextFee : currentFee;
    }

    function scheduleFee(uint256 fee) external {
        require(msg.sender == treasury && fee > 0 && fee <= type(uint128).max, "fee");
        currentFee = baseFee();
        nextFee = fee;
        changeAt = block.timestamp + 7 days;
        emit FeeScheduled(fee, changeAt);
    }

    function quote(string calldata label, uint256 term) public view returns (uint256) {
        require(valid(label) && term >= 1 && term <= 10, "label or term");
        uint256 n = bytes(label).length;
        return baseFee() * (n == 3 ? 128 : n == 4 ? 32 : 1) * term;
    }

    function withdraw() external {
        uint256 amount = address(this).balance;
        require(amount > 0, "empty");
        (bool ok,) = treasury.call{value: amount}("");
        require(ok, "withdrawal");
        emit Withdrawal(amount);
    }

    function available(string calldata label) public view returns (bool) {
        Lease storage l = leases[label];
        return valid(label) && (l.owner == address(0) || block.timestamp >= l.expires + GRACE);
    }

    function resolve(string memory label) public view returns (address) {
        Lease storage l = leases[label];
        return block.timestamp < l.expires ? l.owner : address(0);
    }

    function primary(address owner) external view returns (string memory) {
        string memory name = names[owner];
        if (owner == address(0) || resolve(name) != owner) return "";
        return name;
    }

    function valid(string memory label) public pure returns (bool) {
        bytes memory b = bytes(label);
        if (b.length < 3 || b.length > 32 || b[0] == "-" || b[b.length - 1] == "-") return false;
        for (uint256 i; i < b.length; i++) {
            bytes1 c = b[i];
            if (c == "-" && b[i - 1] != "-") continue;
            if (!(c >= "a" && c <= "z" || c >= "0" && c <= "9")) return false;
        }
        return true;
    }

    /// Compute off-chain. Never send an unrevealed salt to a public RPC.
    function commitment(string calldata label, address owner, bytes32 salt) public view returns (bytes32) {
        return keccak256(abi.encode(block.chainid, address(this), label, owner, salt));
    }

    function commit(bytes32 digest) external {
        readyAt[msg.sender][digest] = block.timestamp + 60;
    }

    function register(string calldata label, bytes32 salt, uint256 term) external payable {
        require(available(label) && msg.value == quote(label, term), "unavailable or wrong price");
        bytes32 digest = commitment(label, msg.sender, salt);
        uint256 ready = readyAt[msg.sender][digest];
        require(ready != 0 && block.timestamp >= ready && block.timestamp < ready + 1 days, "commit window");
        delete readyAt[msg.sender][digest];
        address previous = leases[label].owner;
        if (previous != address(0)) clearPrimary(previous, label);
        uint256 expires = block.timestamp + term * 365 days;
        leases[label] = Lease(msg.sender, expires);
        emit Transfer(label, previous, msg.sender);
        emit ExpiryChanged(label, expires);
    }

    function renew(string calldata label, uint256 term) external payable {
        Lease storage l = leases[label];
        require(l.owner != address(0) && block.timestamp < l.expires + GRACE, "not renewable");
        require(msg.value == quote(label, term), "wrong price");
        l.expires += term * 365 days;
        emit ExpiryChanged(label, l.expires);
    }

    function setPrimary(string calldata label) external {
        require(bytes(label).length == 0 || resolve(label) == msg.sender, "not owner");
        names[msg.sender] = label;
        emit PrimaryChanged(msg.sender, label);
    }

    function clearPrimary(address owner, string calldata label) private {
        if (keccak256(bytes(names[owner])) == keccak256(bytes(label))) {
            delete names[owner];
            emit PrimaryChanged(owner, "");
        }
    }

    function transfer(string calldata label, address to) external {
        require(resolve(label) == msg.sender && to != address(0) && to != msg.sender, "invalid transfer");
        clearPrimary(msg.sender, label);
        leases[label].owner = to;
        emit Transfer(label, msg.sender, to);
    }
}
