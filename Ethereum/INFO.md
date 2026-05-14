# Ethereum

## Solidity

todo lo relacionado a solidity esta en la carpeta

## Knowledge

hay redes diferentes tales como
 
* mainet
* testnet, una de ellas es la sepolia testnet

## Hardhat setting up

* start project
```bash
npm init
```

* install hardhat dependencies
```bash
pnpm add --save-dev hardhat
```

* create hardhat project
```bash
npx hardhat --init
```

* compile smart contracts

This command create artifacts folder, also generates a abi inside artifacts/contracts/<contract.json>/contract.json
```bash
npx hardhat compile
```

* test smart contract
```bash
npx hardhat test
```

* deploy contract into hardhat network

ignition: deploy file
```bash
npx hardhat ignition deploy ./ignition/modules/Counter.ts
```

* Start local hardhat node
```bash
npx hardhat node
```

* modify hardhat.config.ts file to deploy the contract in the local node

```ts
networks: {
    ...
    localhost: {
      type: "http",
      url: "http://128.0.0.1:8545" // please review the address after run npx hardhat node
    },
}
```
* deploy contract into localhost network

ignition: deploy file
```bash
npx hardhat ignition deploy ./ignition/modules/Counter.ts --network localhost
```

## deploy specific contract

* include 
* create ignition module to deploy new contract, create ts file inside **ignition/modules** folder





