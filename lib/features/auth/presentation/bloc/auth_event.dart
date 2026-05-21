abstract class AuthEvent {
  const AuthEvent();
}

class CheckAuthStatusEvent
    extends AuthEvent {
  const CheckAuthStatusEvent();
}

class SendOtpEvent
    extends AuthEvent {
  const SendOtpEvent({
    required this.phoneNumber,
  });

  final String phoneNumber;
}

class VerifyOtpEvent
    extends AuthEvent {
  const VerifyOtpEvent({
    required this.phoneNumber,
    required this.otp,
  });

  final String phoneNumber;

  final String otp;
}

class LogoutEvent
    extends AuthEvent {
  const LogoutEvent();
}