import 'package:equatable/equatable.dart';

enum AuthStatus {
  initial,
  loading,
  otpSent,
  authenticated,
  unauthenticated,
  error,
}

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.initial,
    this.phoneNumber,
    this.errorMessage,
  });

  final AuthStatus status;

  final String? phoneNumber;

  final String? errorMessage;

  AuthState copyWith({
    AuthStatus? status,
    String? phoneNumber,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      phoneNumber:
      phoneNumber ?? this.phoneNumber,
      errorMessage:
      clearError
          ? null
          : errorMessage ??
          this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    phoneNumber,
    errorMessage,
  ];

  @override
  String toString() {
    return '''
AuthState(
  status: $status,
  phoneNumber: $phoneNumber,
  errorMessage: $errorMessage,
)
''';
  }
}