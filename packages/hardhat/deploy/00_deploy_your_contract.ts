import { HardhatRuntimeEnvironment } from "hardhat/types";
import { DeployFunction } from "hardhat-deploy/types";
import { Contract } from "ethers";

/**
 * Deploys TipJarPlus using the deployer account.
 */
const deployTipJarPlus: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployer } = await hre.getNamedAccounts();
  const { deploy } = hre.deployments;

  await deploy("TipJarPlus", {
    from: deployer,
    args: ["0xfF80c7d4044Db6BAABe41C98dCe27123aD8eDB75"],
    log: true,
    autoMine: true,
  });

  const tipJarPlus = await hre.ethers.getContract<Contract>("TipJarPlus", deployer);

  console.log("TipJarPlus deployed at:", await tipJarPlus.getAddress());
  console.log("Owner:", await tipJarPlus.owner());
};

export default deployTipJarPlus;

deployTipJarPlus.tags = ["TipJarPlus"];
