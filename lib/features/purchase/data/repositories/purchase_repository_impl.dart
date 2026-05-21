import '../../domain/repositories/purchase_repository.dart';

import '../datasources/purchase_remote_data_source.dart';

import '../models/create_payment_order_request.dart';
import '../models/create_payment_order_response.dart';
import '../models/my_course_model.dart';
import '../models/verify_payment_request.dart';

class PurchaseRepositoryImpl
    implements PurchaseRepository {

  PurchaseRepositoryImpl(
    this._remoteDataSource,
  );

  final PurchaseRemoteDataSource
      _remoteDataSource;

  @override
  Future<CreatePaymentOrderResponse>
  createOrder(
    CreatePaymentOrderRequest request,
  ) {

    return _remoteDataSource
        .createOrder(request);
  }

  @override
  Future<void> verifyPayment(
    VerifyPaymentRequest request,
  ) {

    return _remoteDataSource
        .verifyPayment(request);
  }

  @override
  Future<List<MyCourseModel>>
  getMyCourses() {

    return _remoteDataSource
        .getMyCourses();
  }
}