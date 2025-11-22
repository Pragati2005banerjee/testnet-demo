// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EconomicLedger {
    struct PaymentTx {
        string txId;
        string fromDid;
        string toDid;
        string batchId;
        uint amount;
        string currency;
        uint timestamp;
        string referenceQualityTxHash;
    }
    PaymentTx[] public payments;

    function addPayment(
        string memory txId,
        string memory fromDid,
        string memory toDid,
        string memory batchId,
        uint amount,
        string memory currency,
        uint timestamp,
        string memory referenceQualityTxHash
    ) public {
        payments.push(PaymentTx(txId, fromDid, toDid, batchId, amount, currency, timestamp, referenceQualityTxHash));
    }

    function getPaymentCount() public view returns (uint) {
        return payments.length;
    }

    function getPayment(uint index) public view returns (
        string memory txId,
        string memory fromDid,
        string memory toDid,
        string memory batchId,
        uint amount,
        string memory currency,
        uint timestamp,
        string memory referenceQualityTxHash
    ) {
        require(index < payments.length, "Invalid index");
        PaymentTx memory p = payments[index];
        return (
            p.txId, p.fromDid, p.toDid, p.batchId, p.amount, p.currency, p.timestamp, p.referenceQualityTxHash
        );
    }
}