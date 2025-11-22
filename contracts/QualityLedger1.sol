// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract QualityLedger {
    struct BatchFingerprintTx {
        string batchId;
        string fingerprint;
    }
    BatchFingerprintTx[] public fingerprints;

    function addFingerprint(string memory batchId, string memory fingerprint) public {
        fingerprints.push(BatchFingerprintTx(batchId, fingerprint));
    }

    function getFingerprintCount() public view returns (uint) {
        return fingerprints.length;
    }

    function getFingerprint(uint index) public view returns (string memory batchId, string memory fingerprint) {
        require(index < fingerprints.length, "Invalid index");
        BatchFingerprintTx memory fingerprintTx = fingerprints[index];
        return (fingerprintTx.batchId, fingerprintTx.fingerprint);
    }
}