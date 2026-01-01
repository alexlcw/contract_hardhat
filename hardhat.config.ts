import hardhatToolboxViemPlugin from "@nomicfoundation/hardhat-toolbox-viem";
import { configVariable, defineConfig } from "hardhat/config";

export default defineConfig({
  plugins: [hardhatToolboxViemPlugin],
  solidity: {
    profiles: {
      default: {
        version: "0.8.28",
      },
      production: {
        version: "0.8.28",
        settings: {
          evmVersion: "paris",
          optimizer: {
            enabled: true,
            runs: 200,
          },
        },
      },
    }
  },
  networks: {
    hardhatMainnet: {
      type: "edr-simulated",
      chainType: "l1",
    },
    hardhatOp: {
      type: "edr-simulated",
      chainType: "op",
    },
    sepolia: {
      type: "http",
      chainType: "l1",
      url: configVariable("SEPOLIA_RPC_URL"),
      accounts: [configVariable("SEPOLIA_PRIVATE_KEY")],
    },
    // 👇 Add this for Besu
    besu: {
      type: "http",
      chainType: "l1",
      url: "http://127.0.0.1:8545",   // Besu dev RPC
      accounts: ["0xc096a07399de8abe15495d4845d807272bbf5e7cc07dc6f7f9f6c81001eeab38"], // replace with your generated private key
      gasPrice: 0                      // dev mode requires gasPrice = 0
    },
  },
});
