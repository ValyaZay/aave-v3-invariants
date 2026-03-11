// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {IPool} from "src/IPool.sol";
import {IPoolDataProvider} from "src/IPoolDataProvider.sol";

contract LiquidationInvariantsTest is Test {
    IPool pool;
    IPoolDataProvider poolDataProvider;

    function setUp()  public {
        pool = IPool(vm.envAddress("AAVE_POOL_ADDRESS"));
        poolDataProvider = IPoolDataProvider(vm.envAddress("AAVE_PROTOCOL_DATA_PROVIDER_ADDRESS"));
        console.log(vm.envAddress("AAVE_POOL_ADDRESS"));
    }

    function test_SomeTest() public {
        /*
        invars to test here:
        Liquidation must decrease user debt.
        Liquidation must decrease user collateral.
        The liquidation allowed only if HF < 1.
        HF monotonisity: HF_after >= HF_before (system tries to maintain it)

         */
        // Arrange
        console.log(vm.envString("ETHEREUM_MAINNET"));

        //fork from a (block number from LiquidationEvent - 1)
        uint256 blockFromEvent = 24634533;
        address userFromEvent = makeAddr("user");

        vm.createSelectFork(vm.envString("ETHEREUM_MAINNET"), blockFromEvent);
        assertEq(block.number, blockFromEvent);
        
        //parse and decode file with LiquidationCallEvent for the last year - take the file from liquidation-research
        string memory json = vm.readFile("data/testDataConverted.json");
        bytes memory data = vm.parseJson(json);
        
        TestRoundData[] memory result = abi.decode(data, (TestRoundData[]));
        console.log(result[0].roundId);
        //for (uint256 i, i < json)
/*
        //record pre-liquidation state
        (,,,,,uint256 hfBefore) = pool.getUserAccountData(userFromEvent);
        console.log(hfBefore);

        (, uint256 currentStableDebt, uint256 currentVariableDebt,,,,,,) = poolDataProvider.getUserReserveData(debtAsset, user)
        (uint256 currentATokenBalance, , ,,,,,,) = poolDataProvider.getUserReserveData(colAsset, user)

        /*
        // 3. Prank liquidator and execute liquidation
vm.prank(liquidator);
pool.liquidationCall(collAsset, debtAsset, user, debtToCover, receiveAToken);

// 4. Record post-liquidation state
uint256 hfAfter = pool.getUserAccountData(user).healthFactor;
uint256 debtAfter = pool.getUserReserveData(user, debtAsset).currentDebt;
uint256 collAfter = pool.getUserReserveData(user, collAsset).currentCollateral;

// 5. Assert invariants
assert(hfAfter >= hfBefore);
assert(debtAfter <= debtBefore);
assert(collAfter <= collBefore);
        
         */
    }
}

struct TestRoundData {
    uint256 roundId;
    uint256 answer;
    uint256 startedAt;
    uint256 updatedAt;
}