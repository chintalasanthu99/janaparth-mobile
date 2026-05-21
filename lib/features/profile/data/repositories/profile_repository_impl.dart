import '../../domain/repositories/profile_repository.dart';

import '../datasources/profile_remote_data_source.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl
    implements ProfileRepository {

  ProfileRepositoryImpl(
    this._remoteDataSource,
  );

  final ProfileRemoteDataSource
      _remoteDataSource;

  @override
  Future<ProfileModel>
  getProfile() {

    return _remoteDataSource
        .getProfile();
  }

  @override
  Future<ProfileModel>
  updateProfile({
    required String name,
    required String email,
    String? profileImageUrl,
  }) {

    return _remoteDataSource
        .updateProfile(
      name: name,
      email: email,
      profileImageUrl:
          profileImageUrl,
    );
  }

  @override
  Future<void>
  logoutAllDevices() {

    return _remoteDataSource
        .logoutAllDevices();
  }

  @override
  Future<void>
  deleteAccount() {

    return _remoteDataSource
        .deleteAccount();
  }
}