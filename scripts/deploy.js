import hardhat from "hardhat";
const { ethers } = hardhat;

async function main() {
  // Deploy EconomicLedger
  const EconomicLedger = await ethers.getContractFactory("EconomicLedger");
  const economicLedger = await EconomicLedger.deploy();
  await economicLedger.deployed();
  console.log("EconomicLedger deployed to:", economicLedger.address);

  // Deploy QualityLedger
  const QualityLedger = await ethers.getContractFactory("QualityLedger");
  const qualityLedger = await QualityLedger.deploy();
  await qualityLedger.deployed();
  console.log("QualityLedger deployed to:", qualityLedger.address);

  // Deploy PaymentAndRouteProofLedger
  const PaymentAndRouteProofLedger = await ethers.getContractFactory("PaymentAndRouteProofLedger");
  const paymentAndRouteProofLedger = await PaymentAndRouteProofLedger.deploy();
  await paymentAndRouteProofLedger.deployed();
  console.log("PaymentAndRouteProofLedger deployed to:", paymentAndRouteProofLedger.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});



  












