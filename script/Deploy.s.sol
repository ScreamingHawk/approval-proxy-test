// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {SingletonDeployer} from "erc2470-libs/script/SingletonDeployer.s.sol";
import {ApprovalProxy} from "../src/ApprovalProxy.sol";
import {FundsReturn} from "../src/FundsReturn.sol";

contract DeployScript is SingletonDeployer {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        bytes32 salt = bytes32(0);

        bytes memory initCode = type(FundsReturn).creationCode;
        address fundsReturnAddr = _deployIfNotAlready("FundsReturn", initCode, salt, pk);

        address[] memory allowlist = new address[](1);
        allowlist[0] = fundsReturnAddr;
        initCode = abi.encodePacked(type(ApprovalProxy).creationCode, abi.encode(allowlist));
        _deployIfNotAlready("ApprovalProxy", initCode, salt, pk);
    }
}
