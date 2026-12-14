// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
import {MessageHashUtils} from "@openzeppelin/contracts/utils/cryptography/MessageHashUtils.sol";
contract SignedMessage {
    function digest(string calldata message) public pure returns(bytes32){return MessageHashUtils.toEthSignedMessageHash(bytes(message));}
    function recover(string calldata message,bytes calldata signature) external pure returns(address){return ECDSA.recover(digest(message),signature);}
    function verify(address expected,string calldata message,bytes calldata signature) external pure returns(bool){(address signer,ECDSA.RecoverError err,)=ECDSA.tryRecover(digest(message),signature); return expected!=address(0)&&err==ECDSA.RecoverError.NoError&&signer==expected;}
}
