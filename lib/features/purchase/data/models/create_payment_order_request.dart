class CreatePaymentOrderRequest {

  const CreatePaymentOrderRequest({
    required this.courseIds,
    required this.idempotencyKey,
  });

  final List<String> courseIds;

  final String idempotencyKey;

  Map<String, dynamic> toJson() {

    return {
      'courseIds': courseIds,
      'idempotencyKey': idempotencyKey,
    };
  }
}