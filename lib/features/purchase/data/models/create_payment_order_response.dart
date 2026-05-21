class CreatePaymentOrderResponse {

  const CreatePaymentOrderResponse({
    required this.orderId,
    required this.orderNumber,
    required this.providerOrderId,
    required this.amount,
    required this.currency,
    required this.provider,
    required this.publicKey,
    required this.expiresAt,
  });

  final String orderId;

  final String orderNumber;

  final String providerOrderId;

  final double amount;

  final String currency;

  final String provider;

  final String publicKey;

  final int expiresAt;

  factory CreatePaymentOrderResponse.fromJson(
    Map<String, dynamic> json,
  ) {

    return CreatePaymentOrderResponse(
      orderId:
          json['orderId']
              ?.toString() ??
          '',

      orderNumber:
          json['orderNumber']
              ?.toString() ??
          '',

      providerOrderId:
          json['providerOrderId']
              ?.toString() ??
          '',

      amount:
          (json['amount'] as num?)
              ?.toDouble() ??
          0,

      currency:
          json['currency']
              ?.toString() ??
          'INR',

      provider:
          json['provider']
              ?.toString() ??
          '',

      publicKey:
          json['publicKey']
              ?.toString() ??
          '',

      expiresAt:
          (json['expiresAt']
              as num?)
              ?.toInt() ??
          0,
    );
  }
}