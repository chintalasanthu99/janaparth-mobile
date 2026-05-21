import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:uuid/uuid.dart';

import '../../data/models/create_payment_order_request.dart';
import '../../data/models/verify_payment_request.dart';

import '../../domain/repositories/purchase_repository.dart';

import 'purchase_event.dart';
import 'purchase_state.dart';

class PurchaseBloc
    extends Bloc<
        PurchaseEvent,
        PurchaseState> {

  PurchaseBloc(
    this._repository,
  ) : super(
          const PurchaseState(),
        ) {

    on<CreateOrderEvent>(
      _onCreateOrder,
    );

    on<VerifyPaymentEvent>(
      _onVerifyPayment,
    );
  }

  final PurchaseRepository
      _repository;

  Future<void> _onCreateOrder(
    CreateOrderEvent event,
    Emitter<PurchaseState> emit,
  ) async {

    try {

      emit(
        state.copyWith(
          status:
              PurchaseStatus.loading,
        ),
      );

      final response =
          await _repository.createOrder(
        CreatePaymentOrderRequest(
          courseIds: [
            event.courseId,
          ],

          idempotencyKey:
              const Uuid().v4(),
        ),
      );

      emit(
        state.copyWith(
          status:
              PurchaseStatus
                  .orderCreated,

          order: response,
        ),
      );

    } catch (e) {

      emit(
        state.copyWith(
          status:
              PurchaseStatus.error,

          errorMessage:
              e.toString(),
        ),
      );
    }
  }

  Future<void> _onVerifyPayment(
    VerifyPaymentEvent event,
    Emitter<PurchaseState> emit,
  ) async {

    try {

      emit(
        state.copyWith(
          status:
              PurchaseStatus
                  .verifying,
        ),
      );

      await _repository.verifyPayment(
        VerifyPaymentRequest(
          providerOrderId:
              event.providerOrderId,

          providerPaymentId:
              event.providerPaymentId,

          signature:
              event.signature,

          gatewayPayload:
              event.gatewayPayload,
        ),
      );

      emit(
        state.copyWith(
          status:
              PurchaseStatus.success,
        ),
      );

    } catch (e) {

      emit(
        state.copyWith(
          status:
              PurchaseStatus.error,

          errorMessage:
              e.toString(),
        ),
      );
    }
  }
}