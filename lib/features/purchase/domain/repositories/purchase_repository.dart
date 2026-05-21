import '../../data/models/create_payment_order_request.dart';
import '../../data/models/create_payment_order_response.dart';
import '../../data/models/my_course_model.dart';
import '../../data/models/verify_payment_request.dart';

abstract class PurchaseRepository {

  Future<CreatePaymentOrderResponse>
  createOrder(
    CreatePaymentOrderRequest request,
  );

  Future<void> verifyPayment(
    VerifyPaymentRequest request,
  );

  Future<List<MyCourseModel>>
  getMyCourses();
}