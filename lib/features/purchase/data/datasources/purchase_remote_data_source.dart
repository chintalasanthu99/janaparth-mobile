import 'package:dio/dio.dart';

import '../../../../core/api/api_error_handler.dart';
import '../../../../core/models/api_response_model.dart';
import '../../../../core/network/dio_client.dart';

import '../models/create_payment_order_request.dart';
import '../models/create_payment_order_response.dart';
import '../models/my_course_model.dart';
import '../models/verify_payment_request.dart';

class PurchaseRemoteDataSource {

  PurchaseRemoteDataSource(
    this._dioClient,
  );

  final DioClient _dioClient;

  Future<CreatePaymentOrderResponse>
  createOrder(
    CreatePaymentOrderRequest request,
  ) async {

    try {

      final Response response =
          await _dioClient.client.post(
        '/purchase/orders',
        data: request.toJson(),
      );

      final apiResponse =
          ApiResponseModel.fromJson(
        response.data,
        (json) =>
            CreatePaymentOrderResponse
                .fromJson(json),
      );

      return apiResponse.data;

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(e);
    }
  }

  Future<void> verifyPayment(
    VerifyPaymentRequest request,
  ) async {

    try {

      await _dioClient.client.post(
        '/purchase/verify',
        data: request.toJson(),
      );

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(e);
    }
  }

  Future<List<MyCourseModel>>
  getMyCourses() async {

    try {

      final Response response =
          await _dioClient.client.get(
        '/purchase/my-courses',
      );

      final apiResponse =
          ApiResponseModel.fromJson(
        response.data,
        (json) {

          final List data =
              json as List;

          return data
              .map(
                (e) =>
                    MyCourseModel
                        .fromJson(e),
              )
              .toList();
        },
      );

      return apiResponse.data;

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(e);
    }
  }
}