import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:razorpay_flutter/razorpay_flutter.dart';

import 'package:academy/features/purchase/data/models/create_payment_order_response.dart';

class RazorpayService {

  RazorpayService() {

    _razorpay = Razorpay();
  }

  late final Razorpay _razorpay;

  VoidCallback? _onPaymentSuccess;

  Function(String message)?
      _onPaymentError;

  Function(
    String paymentId,
    String orderId,
    String signature,
    String payload,
  )?
      _onVerifyPayment;

  void initialize({
    required VoidCallback
        onPaymentSuccess,

    required Function(String message)
        onPaymentError,

    required Function(
      String paymentId,
      String orderId,
      String signature,
      String payload,
    )
        onVerifyPayment,
  }) {

    _onPaymentSuccess =
        onPaymentSuccess;

    _onPaymentError =
        onPaymentError;

    _onVerifyPayment =
        onVerifyPayment;

    _razorpay.on(
      Razorpay.EVENT_PAYMENT_SUCCESS,
      _handlePaymentSuccess,
    );

    _razorpay.on(
      Razorpay.EVENT_PAYMENT_ERROR,
      _handlePaymentError,
    );

    _razorpay.on(
      Razorpay.EVENT_EXTERNAL_WALLET,
      _handleExternalWallet,
    );
  }

  void openCheckout({
    required CreatePaymentOrderResponse
        order,

    required String name,

    required String description,

    required String email,

    required String contact,
  }) {

    final options = {

      'key':
          order.publicKey,

      'amount':
          (order.amount * 100)
              .toInt(),

      'name':
          name,

      'description':
          description,

      'order_id':
          order.providerOrderId,

      'currency':
          order.currency,

      'timeout':
          300,

      'prefill': {

        'contact':
            contact,

        'email':
            email,
      },

      'theme': {

        'color':
            '#F4B731',
      },
    };

    _razorpay.open(options);
  }

  void _handlePaymentSuccess(
    PaymentSuccessResponse response,
  ) {

    final payload = jsonEncode({

      'providerPaymentId':
          response.paymentId,

      'providerOrderId':
          response.orderId,

      'signature':
          response.signature,
    });

    _onVerifyPayment?.call(
      response.paymentId ?? '',
      response.orderId ?? '',
      response.signature ?? '',
      payload,
    );
  }

  void _handlePaymentError(
    PaymentFailureResponse response,
  ) {

    _onPaymentError?.call(
      response.message ??
          'Payment failed',
    );
  }

  void _handleExternalWallet(
    ExternalWalletResponse response,
  ) {

    debugPrint(
      'External Wallet: '
      '${response.walletName}',
    );
  }

  void dispose() {

    _razorpay.clear();
  }
}