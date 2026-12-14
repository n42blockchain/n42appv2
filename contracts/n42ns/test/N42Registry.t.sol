// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;
import "../src/N42Registry.sol";

interface Vm {
    function deal(address who, uint256 balance) external;
    function warp(uint256 time) external;
    function prank(address who) external;
    function expectRevert() external;
}

contract RegistryTest {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
    N42Registry r = new N42Registry(payable(address(456)), 4 ether);
    address other = address(123);
    bytes32 salt = keccak256("test-only");

    function prepare() internal {
        r.commit(r.commitment("alice", address(this), salt));
    }

    function testRegistrationAndTransfer() public {
        prepare();
        vm.warp(block.timestamp + 60);
        r.register{value: 4 ether}("alice", salt, 1);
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
        r.register{value: 4 ether}("alice", salt, 1);
    }

    function testTimingAndCopiedCommit() public {
        vm.deal(other, 10 ether);
        bytes32 digest = r.commitment("alice", address(this), salt);
        vm.prank(other);
        r.commit(digest);
        prepare();
        vm.expectRevert();
        r.register{value: 4 ether}("alice", salt, 1);
        vm.warp(block.timestamp + 60);
        vm.expectRevert();
        vm.prank(other);
        r.register{value: 4 ether}("alice", salt, 1);
        vm.expectRevert();
        r.register{value: 4 ether}("alice", bytes32(uint256(1)), 1);
        vm.warp(block.timestamp + 1 days);
        vm.expectRevert();
        r.register{value: 4 ether}("alice", salt, 1);
    }

    function testPricesAndTreasury() public {
        require(r.quote("abc", 1) == 512 ether && r.quote("abcd", 1) == 128 ether);
        require(r.quote("alice", 10) == 40 ether);
        vm.expectRevert();
        r.quote("ab", 1);
        vm.expectRevert();
        r.quote("abc", 0);
        vm.expectRevert();
        r.quote("abc", 11);
        prepare();
        vm.warp(block.timestamp + 60);
        vm.expectRevert();
        r.register{value: 3 ether}("alice", salt, 1);
        vm.expectRevert();
        r.register{value: 5 ether}("alice", salt, 1);
        r.register{value: 4 ether}("alice", salt, 1);
        r.withdraw();
        require(address(456).balance == 4 ether && address(r).balance == 0);
    }

    function testExpiryGraceAndReclaim() public {
        prepare();
        vm.warp(block.timestamp + 60);
        r.register{value: 4 ether}("alice", salt, 1);
        r.setPrimary("alice");
        uint256 end = block.timestamp + 365 days;
        vm.warp(end);
        require(r.resolve("alice") == address(0) && bytes(r.primary(address(this))).length == 0);
        require(!r.available("alice"));
        vm.expectRevert();
        r.transfer("alice", other);
        vm.warp(end + 89 days);
        r.renew{value: 4 ether}("alice", 1);
        require(r.resolve("alice") == address(this));
        vm.warp(end + 365 days + 90 days);
        require(r.available("alice"));
        vm.expectRevert();
        r.renew{value: 4 ether}("alice", 1);
        prepare();
        vm.warp(block.timestamp + 60);
        r.register{value: 4 ether}("alice", salt, 1);
        require(bytes(r.primary(address(this))).length == 0);
    }

    function testPriceDelay() public {
        vm.expectRevert();
        r.scheduleFee(5 ether);
        vm.prank(address(456));
        r.scheduleFee(5 ether);
        vm.warp(block.timestamp + 7 days - 1);
        require(r.quote("alice", 1) == 4 ether);
        vm.warp(block.timestamp + 1);
        require(r.quote("alice", 1) == 5 ether);
        vm.prank(address(456));
        r.scheduleFee(6 ether);
        require(r.quote("alice", 1) == 5 ether);
    }

    function testLabels() public view {
        require(r.valid("a-1") && r.valid("123"));
        require(!r.valid("ab") && !r.valid("-abc") && !r.valid("abc-"));
        require(!r.valid("foo.eth") && !r.valid("Alice") && !r.valid("xn--foo"));
        require(!r.valid("abc123456789012345678901234567890"));
    }
}
