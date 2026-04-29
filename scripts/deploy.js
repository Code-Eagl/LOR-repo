const hre = require("hardhat");

async function main() {
  const Contract = await hre.ethers.getContractFactory("LOR");
  console.log("Deploying contract...");
  const contract = await Contract.deploy();
  await contract.waitForDeployment(); // ✅ REQUIRED in Hardhat v3
  //   await contract.deployed();
  console.log(`Contract deployed to: ${contract.target}`); // ✅ this is likely missing
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
