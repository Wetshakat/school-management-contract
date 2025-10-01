// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {SchoolFactory} from "../src/SchoolFactory.sol";
import {Management} from "../src/Management.sol";

contract SchoolScript is Script {
    SchoolFactory public factory;
    Management public school;

    string constant SCHOOL_NAME = "Racy High";
    string constant PO_BOX = "P.O. Box 123";
    string constant SCHOOL_ADDRESS = "123 Lamingo Street";
    string constant PRINCIPAL = "Racy Exchange";

    address public schoolOwner;

    function setUp() public {
       
        schoolOwner = vm.envAddress("SCHOOL_OWNER");
    }

    function run() public {
       
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

       
        factory = new SchoolFactory();
        console.log("SchoolFactory deployed at:", address(factory));

       
        factory.createSchool(
            schoolOwner,
            SCHOOL_NAME,
            PO_BOX,
            SCHOOL_ADDRESS,
            PRINCIPAL
        );

      
        address schoolAddr = factory.getSchool(schoolOwner);
        school = Management(schoolAddr);

        console.log("School deployed at:", schoolAddr);

        vm.stopBroadcast();
    }
}
