abstract class AuthRepository {

  Future<void> sendOtp({
    required String phoneNumber,
  });

  Future<void> verifyOtp({
    required String phoneNumber,
    required String otp,
  });

  Future<void> logout();

  Future<bool> isLoggedIn();

  Future<bool> refreshSession();
}