// SPDX-License-Identifier: AGPL-3.0
pragma solidity ^0.8.0;

interface IPoolDataProvider {
    function getUserReserveData(
        address asset,
        address user
    )
        external
        view
        returns (
        uint256 currentATokenBalance,
        uint256 currentStableDebt,
        uint256 currentVariableDebt,
        uint256 principalStableDebt,
        uint256 scaledVariableDebt,
        uint256 stableBorrowRate,
        uint256 liquidityRate,
        uint40 stableRateLastUpdated,
        bool usageAsCollateralEnabled
        );
}