import '../../data/models/profile_model.dart';

abstract class ProfileRepository {

  Future<ProfileModel>
  getProfile();

  Future<ProfileModel>
  updateProfile({
    required String name,
    required String email,
    String? profileImageUrl,
  });

  Future<void>
  logoutAllDevices();

  Future<void>
  deleteAccount();
}