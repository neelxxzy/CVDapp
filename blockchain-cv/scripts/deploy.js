const hre = require("hardhat");

async function main() {
  console.log("Deploying Resume contract...");

  const Resume = await hre.ethers.getContractFactory("Resume");
  const resume = await Resume.deploy();

  await resume.waitForDeployment();

  console.log("Resume contract deployed to:", await resume.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});