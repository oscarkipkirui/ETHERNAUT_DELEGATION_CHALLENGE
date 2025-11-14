# Ethernaut Delegation — Personal Notes

## Challenge Overview

- **Ethernaut Level:** Delegation
- **Network:** Sepolia Testnet
- **Goal:** Become the owner of the Delegation contract.

The Delegation target contract makes unknown calls fall back into the Delegate contract using:

```solidity
(bool result, ) = address(delegate).delegatecall(msg.data);
```
