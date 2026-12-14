// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;
import "../src/N42Registry.sol";

interface Vm {
    function warp(uint256 time) external;
    function prank(address who) external;
    function expectRevert() external;
}

contract RegistryTest {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
    N42Registry r = new N42Registry();
    address other = address(123);
    bytes32 salt = keccak256("test-only");

    function prepare() internal {
        r.commit(r.commitment("alice", address(this), salt));
    }

    function testRegistrationAndTransfer() public {
        prepare();
        vm.warp(block.timestamp + 60);
        r.register("alice", salt);
        require(r.resolve("alice") == address(this));
        require(bytes(r.primary(address(this))).length == 0);
        r.setPrimary("alice");
        require(keccak256(bytes(r.primary(address(this)))) == keccak256("alice"));
        vm.expectRevert();
        vm.prank(other);
        r.setPrimary("alice");
        vm.expectRevert();
        vm.prank(other);
        r.transfer("alice", other);
        vm.expectRevert();
        r.transfer("alice", address(0));
        r.transfer("alice", other);
        require(r.resolve("alice") == other && bytes(r.primary(address(this))).length == 0);
        require(bytes(r.primary(other)).length == 0);
        prepare();
        vm.warp(block.timestamp + 60);
        vm.expectRevert();
        r.register("alice", salt);
    }

    function testTimingAndCopiedCommit() public {
        bytes32 digest = r.commitment("alice", address(this), salt);
        vm.prank(other);
        r.commit(digest);
        prepare();
        vm.expectRevert();
        r.register("alice", salt);
        vm.warp(block.timestamp + 60);
        vm.expectRevert();
        vm.prank(other);
        r.register("alice", salt);
        vm.expectRevert();
        r.register("alice", bytes32(uint256(1)));
        vm.warp(block.timestamp + 1 days);
        vm.expectRevert();
        r.register("alice", salt);
    }

    function testLabels() public view {
        require(r.valid("a-1") && r.valid("123"));
        require(!r.valid("ab") && !r.valid("-abc") && !r.valid("abc-"));
        require(!r.valid("foo.eth") && !r.valid("Alice") && !r.valid("xn--foo"));
        require(!r.valid("abc123456789012345678901234567890"));
    }
}
