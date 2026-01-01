import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("TokenModule", (m) => {
  // Deploy the Token contract (constructor has no arguments)
  const token = m.contract("Token");

  return { token };
});
