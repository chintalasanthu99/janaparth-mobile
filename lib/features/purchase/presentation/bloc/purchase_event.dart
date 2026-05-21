abstract class PurchaseEvent {

  const PurchaseEvent();
}

class CreateOrderEvent
    extends PurchaseEvent {

  const CreateOrderEvent({
    required this.courseId,
  });

  final String courseId;
}

class VerifyPaymentEvent
    extends PurchaseEvent {

  const VerifyPaymentEvent({
    required this.providerOrderId,
    required this.providerPaymentId,
    required this.signature,
    required this.gatewayPayload,
  });

  final String providerOrderId;

  final String providerPaymentId;

  final String signature;

  final String gatewayPayload;
}