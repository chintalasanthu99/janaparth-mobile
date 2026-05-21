class VerifyPaymentRequest {

  const VerifyPaymentRequest({
    required this.providerOrderId,
    required this.providerPaymentId,
    required this.signature,
    required this.gatewayPayload,
  });

  final String providerOrderId;

  final String providerPaymentId;

  final String signature;

  final String gatewayPayload;

  Map<String, dynamic> toJson() {

    return {
      'providerOrderId':
          providerOrderId,

      'providerPaymentId':
          providerPaymentId,

      'signature':
          signature,

      'gatewayPayload':
          gatewayPayload,
    };
  }
}