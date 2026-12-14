# EIP-191 Signed Messages

Assignment 11 | Solidity 0.8.24 | Foundry

## Objective
Verify a wallet personal-sign message and demonstrate that altering it invalidates the expected signer.

## Project layout
- `src/Assignment.sol` — implementation
- `test/Assignment.t.sol` — local Foundry tests
- `script/Deploy.s.sol` — deployment entry point
- `setup.sh` — pinned library installation
- `.github/workflows/ci.yml` — build/test workflow

## Getting started
Install Foundry from https://getfoundry.sh/introduction/installation/ and Git. From this repository:

```bash
bash setup.sh
forge build
forge test -vvv
```

## Deploy
Start `anvil` in a separate terminal. Import a dedicated test-only signer with `cast wallet import test-deployer --interactive` (never commit keys). Set any variables documented below; use `cp .env.example .env`, edit, then `set -a; source .env; set +a`.

```bash
forge script script/Deploy.s.sol:Deploy --rpc-url http://127.0.0.1:8545 --account test-deployer --sender YOUR_SIGNER_ADDRESS --broadcast
```

Replace the RPC URL with a configured testnet URL for live testing. Fund the signer with test ETH. Do not use mainnet or real funds.

## Demonstration and design notes
`cast wallet sign --account test-deployer "Hello blockchain"` signs the personal-message digest. Use `cast call CONTRACT "verify(address,string,bytes)(bool)" SIGNER "Hello blockchain" SIGNATURE --rpc-url "$RPC_URL"`. Replace the message and repeat. This verifier does not authorize transactions or prevent replay; for authorization use nonces and domain binding. https://eips.ethereum.org/EIPS/eip-191

## Verification status
Educational starter project. Source and tests supplied; not independently compiled or executed in the generation environment. Run the commands above and record actual output before claiming passing tests or deployed addresses. Not audited or production-ready.
