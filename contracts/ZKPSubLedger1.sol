// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentAndRouteProofLedger {
    // Payment Proof Section
    struct PaymentProofTx {
        string paymentId;
        uint dueDate;
        string proof; // Can be bytes in a real application; string for demo
    }
    PaymentProofTx[] public paymentProofs;

    function addPaymentProof(
        string memory paymentId,
        uint dueDate,
        string memory proof
    ) public {
        paymentProofs.push(PaymentProofTx(paymentId, dueDate, proof));
    }

    function getPaymentProofCount() public view returns (uint) {
        return paymentProofs.length;
    }

    function getPaymentProof(uint index) public view returns (
        string memory paymentId,
        uint dueDate,
        string memory proof
    ) {
        require(index < paymentProofs.length, "Invalid index");
        PaymentProofTx memory paymentProofTx = paymentProofs[index];
        return (paymentProofTx.paymentId, paymentProofTx.dueDate, paymentProofTx.proof);
    }

    // Route Proof Section
    struct RouteProofTx {
        string batchId;
        string allowedRouteHash;
        string proof;
    }
    RouteProofTx[] public routeProofs;

    function addRouteProof(
        string memory batchId,
        string memory allowedRouteHash,
        string memory proof
    ) public {
        routeProofs.push(RouteProofTx(batchId, allowedRouteHash, proof));
    }

    function getRouteProofCount() public view returns (uint) {
        return routeProofs.length;
    }

    function getRouteProof(uint index) public view returns (
        string memory batchId,
        string memory allowedRouteHash,
        string memory proof
    ) {
        require(index < routeProofs.length, "Invalid index");
        RouteProofTx memory routeProofTx = routeProofs[index];
        return (routeProofTx.batchId, routeProofTx.allowedRouteHash, routeProofTx.proof);
    }
}