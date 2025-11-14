# Ethernaut — Delegation (DelegationHack)

This repository contains my Foundry solution for the **Ethernaut Delegation** challenge.

> **Important:** The Ethernaut target contract instance was deployed by the Ethernaut web platform on Sepolia.  
> This repository only contains the exploit logic and scripts that interact with that Ethernaut-deployed target.

---

## What’s in this repo

- `src/`
  - `DelegationHack.sol` — optional helper contract (not required for the real exploit, but included for study).
  - `IDelegation.sol` — minimal interface for reading owner state.
- `script/`
  - `DeployDelegationHackt.s.sol` — Foundry script that sends the `pwn()` function selector to the Delegation contract.
- `README.md` — this document.
- `notes.md` — deeper explanation of the vulnerability.

---

## Summary of the exploit

The Delegation contract contains a fallback function that performs:

```solidity
delegate.delegatecall(msg.data);
```
