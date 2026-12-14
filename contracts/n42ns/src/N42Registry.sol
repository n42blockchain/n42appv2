// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

/// Single-label .n42 names. The owner is always the payment recipient.
contract N42Registry {
    mapping(string => address) public resolve;
    mapping(address => string) public primary;
    mapping(address => mapping(bytes32 => uint256)) private readyAt;

    event Transfer(string label, address indexed from, address indexed to);
    event PrimaryChanged(address indexed owner, string label);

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

    function register(string calldata label, bytes32 salt) external {
        require(valid(label) && resolve[label] == address(0), "invalid or taken");
        bytes32 digest = commitment(label, msg.sender, salt);
        uint256 ready = readyAt[msg.sender][digest];
        require(ready != 0 && block.timestamp >= ready && block.timestamp < ready + 1 days, "commit window");
        delete readyAt[msg.sender][digest];
        resolve[label] = msg.sender;
        emit Transfer(label, address(0), msg.sender);
    }

    function setPrimary(string calldata label) external {
        require(bytes(label).length == 0 || resolve[label] == msg.sender, "not owner");
        primary[msg.sender] = label;
        emit PrimaryChanged(msg.sender, label);
    }

    function transfer(string calldata label, address to) external {
        require(resolve[label] == msg.sender && to != address(0) && to != msg.sender, "invalid transfer");
        if (keccak256(bytes(primary[msg.sender])) == keccak256(bytes(label))) {
            delete primary[msg.sender];
            emit PrimaryChanged(msg.sender, "");
        }
        resolve[label] = to;
        emit Transfer(label, msg.sender, to);
    }
}
