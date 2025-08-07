const hre = require("hardhat");

async function main() {
    console.log("Deploying GaslessNFTClaim contract...");

    // Get the contract factory
    const GaslessNFTClaim = await hre.ethers.getContractFactory("GaslessNFTClaim");

    // Deploy the contract
    const gaslessNFTClaim = await GaslessNFTClaim.deploy();

    // Wait for deployment to finish
    await gaslessNFTClaim.waitForDeployment();

    // Get the deployed contract address
    const address = await gaslessNFTClaim.getAddress();

    console.log("GaslessNFTClaim deployed to:", address);
    console.log("\n=== DEPLOYMENT INFO ===");
    console.log("Contract Address:", address);
    console.log("Network:", hre.network.name);
    console.log("Deployer:", await gaslessNFTClaim.signer.getAddress());

    console.log("\n=== NEXT STEPS ===");
    console.log("1. Copy the contract address above");
    console.log("2. Open index.html in your browser");
    console.log("3. Open browser console and run: setContractAddress('" + address + "')");
    console.log("4. Connect your wallet and start using the application!");

    return address;
}

// We recommend this pattern to be able to use async/await everywhere
// and properly handle errors.
main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
}); 