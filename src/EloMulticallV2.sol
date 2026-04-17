// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract EloMulticallV2 {
    struct Call {
        address target;
        uint256 gasLimit;
        bytes callData;
    }

    struct Result {
        bool success;
        uint256 gasUsed;
        bytes returnData;
    }

    function gasLeft() external view returns (uint256) {
        return gasleft();
    }

    function gaslimit() external view returns (uint256) {
        return block.gaslimit;
    }

    function multicall(Call[] calldata calls)
        external
        returns (uint256 blockNumber, Result[] memory returnData)
    {
        blockNumber = block.number;
        returnData = new Result[](calls.length);
        for (uint256 i = 0; i < calls.length; i++) {
            uint256 gasBefore = gasleft();
            (bool success, bytes memory ret) = calls[i].target.call{gas: calls[i].gasLimit}(calls[i].callData);
            uint256 gasAfter = gasleft();
            returnData[i] = Result(success, gasBefore - gasAfter, ret);
        }
    }

    function multicallWithGasLimitation(Call[] calldata calls, uint256 gasBuffer)
        external
        returns (uint256 blockNumber, Result[] memory returnData, uint256 lastSuccessIndex)
    {
        blockNumber = block.number;
        returnData = new Result[](calls.length);
        for (uint256 i = 0; i < calls.length; i++) {
            if (gasleft() < gasBuffer) {
                return (blockNumber, returnData, i > 0 ? i - 1 : 0);
            }
            uint256 gasBefore = gasleft();
            (bool success, bytes memory ret) = calls[i].target.call{gas: calls[i].gasLimit}(calls[i].callData);
            uint256 gasAfter = gasleft();
            returnData[i] = Result(success, gasBefore - gasAfter, ret);
            if (success) {
                lastSuccessIndex = i;
            }
        }
    }
}
