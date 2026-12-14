// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testSignAndTamper() public {
        SignedMessage s=new SignedMessage(); (address alice,uint256 key)=makeAddrAndKey("alice");
        (uint8 v,bytes32 r,bytes32 ss)=vm.sign(key,s.digest("Hello blockchain")); bytes memory sig=abi.encodePacked(r,ss,v);
        assertEq(s.recover("Hello blockchain",sig),alice); assertTrue(s.verify(alice,"Hello blockchain",sig));
        assertFalse(s.verify(alice,"Hello Ethereum",sig)); assertFalse(s.verify(alice,"Hello blockchain",hex"12"));
    }
}
