import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/secure_storage_service.dart';

import '../../domain/repositories/auth_repository.dart';

import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl
    implements AuthRepository {

  AuthRepositoryImpl(
      this._remoteDataSource,
      this._secureStorageService,
      );

  final AuthRemoteDataSource
  _remoteDataSource;

  final SecureStorageService
  _secureStorageService;

  @override
  Future<void> sendOtp({
    required String phoneNumber,
  }) async {

    await _remoteDataSource.sendOtp(
      phoneNumber,
    );
  }

  @override
  Future<void> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {

    final response =
    await _remoteDataSource.verifyOtp(
      phoneNumber: phoneNumber,
      otp: otp,
    );

    await _saveTokens(
      accessToken:
      response.accessToken,

      refreshToken:
      response.refreshToken,
    );
  }

  @override
  Future<bool> refreshSession() async {

    try {

      final refreshToken =
      await _secureStorageService.read(
        StorageKeys.refreshToken,
      );

      if (refreshToken == null ||
          refreshToken.isEmpty) {

        return false;
      }

      final response =
      await _remoteDataSource
          .refreshToken(
        refreshToken:
        refreshToken,
      );

      await _saveTokens(
        accessToken:
        response.accessToken,

        refreshToken:
        response.refreshToken,
      );

      return true;

    } catch (_) {

      await logout();

      return false;
    }
  }

  @override
  Future<bool> isLoggedIn() async {

    return refreshSession();
  }

  @override
  Future<void> logout() async {

    await _secureStorageService
        .clear();
  }

  Future<void> _saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {

    await _secureStorageService.write(
      key: StorageKeys.accessToken,
      value: accessToken,
    );

    await _secureStorageService.write(
      key: StorageKeys.refreshToken,
      value: refreshToken,
    );
  }
}