import 'package:equatable/equatable.dart';

abstract class ProfileEvent
    extends Equatable {

  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileEvent
    extends ProfileEvent {

  const LoadProfileEvent();
}

class RefreshProfileEvent
    extends ProfileEvent {

  const RefreshProfileEvent();
}

class LogoutAllDevicesEvent
    extends ProfileEvent {

  const LogoutAllDevicesEvent();
}

class DeleteAccountEvent
    extends ProfileEvent {

  const DeleteAccountEvent();
}

class UpdateProfileEvent
    extends ProfileEvent {

  const UpdateProfileEvent({
    required this.name,
    required this.email,
    this.profileImageUrl,
  });

  final String name;

  final String email;

  final String? profileImageUrl;

  @override
  List<Object?> get props => [
        name,
        email,
        profileImageUrl,
      ];
}