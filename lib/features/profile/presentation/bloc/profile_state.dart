import 'package:equatable/equatable.dart';

import '../../data/models/profile_model.dart';

enum ProfileStatus {

  initial,

  loading,

  loaded,

  updating,

  success,

  error,

  deleting,

  loggingOut,
}

class ProfileState
    extends Equatable {

  const ProfileState({
    this.status =
        ProfileStatus.initial,

    this.profile,

    this.errorMessage,
  });

  final ProfileStatus status;

  final ProfileModel? profile;

  final String? errorMessage;

  ProfileState copyWith({
    ProfileStatus? status,
    ProfileModel? profile,
    String? errorMessage,
  }) {

    return ProfileState(
      status:
          status ?? this.status,

      profile:
          profile ?? this.profile,

      errorMessage:
          errorMessage ??
              this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        profile,
        errorMessage,
      ];
}