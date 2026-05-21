import '../../data/models/create_payment_order_response.dart';

enum PurchaseStatus {

  initial,

  loading,

  orderCreated,

  verifying,

  success,

  error,
}

class PurchaseState {

  const PurchaseState({
    this.status =
        PurchaseStatus.initial,

    this.order,

    this.errorMessage,
  });

  final PurchaseStatus status;

  final CreatePaymentOrderResponse?
      order;

  final String? errorMessage;

  PurchaseState copyWith({
    PurchaseStatus? status,
    CreatePaymentOrderResponse?
        order,
    String? errorMessage,
  }) {

    return PurchaseState(
      status:
          status ?? this.status,

      order:
          order ?? this.order,

      errorMessage:
          errorMessage ??
              this.errorMessage,
    );
  }
}