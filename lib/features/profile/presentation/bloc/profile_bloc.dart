import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/api/api_exception.dart';

import '../../domain/repositories/profile_repository.dart';

import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc
    extends Bloc<
        ProfileEvent,
        ProfileState> {

  ProfileBloc(
    this._repository,
  ) : super(
          const ProfileState(),
        ) {

    on<LoadProfileEvent>(
      _onLoadProfile,
    );

    on<RefreshProfileEvent>(
      _onRefreshProfile,
    );

    on<UpdateProfileEvent>(
      _onUpdateProfile,
    );

    on<LogoutAllDevicesEvent>(
      _onLogoutAllDevices,
    );

    on<DeleteAccountEvent>(
      _onDeleteAccount,
    );
  }

  final ProfileRepository
      _repository;

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {

    try {

      emit(
        state.copyWith(
          status:
              ProfileStatus.loading,
        ),
      );

      final profile =
          await _repository
              .getProfile();

      emit(
        state.copyWith(
          status:
              ProfileStatus.loaded,

          profile: profile,
        ),
      );

    } on ApiException catch (e) {

      emit(
        state.copyWith(
          status:
              ProfileStatus.error,

          errorMessage:
              e.message,
        ),
      );
    }
  }

  Future<void> _onRefreshProfile(
    RefreshProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {

    try {

      final profile =
          await _repository
              .getProfile();

      emit(
        state.copyWith(
          status:
              ProfileStatus.loaded,

          profile: profile,
        ),
      );

    } on ApiException catch (e) {

      emit(
        state.copyWith(
          status:
              ProfileStatus.error,

          errorMessage:
              e.message,
        ),
      );
    }
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {

    try {

      emit(
        state.copyWith(
          status:
              ProfileStatus.updating,
        ),
      );

      final profile =
          await _repository
              .updateProfile(
        name: event.name,
        email: event.email,
        profileImageUrl:
            event.profileImageUrl,
      );

      emit(
        state.copyWith(
          status:
              ProfileStatus.success,

          profile: profile,
        ),
      );

    } on ApiException catch (e) {

      emit(
        state.copyWith(
          status:
              ProfileStatus.error,

          errorMessage:
              e.message,
        ),
      );
    }
  }

  Future<void>
  _onLogoutAllDevices(
    LogoutAllDevicesEvent event,
    Emitter<ProfileState> emit,
  ) async {

    try {

      emit(
        state.copyWith(
          status:
              ProfileStatus.loggingOut,
        ),
      );

      await _repository
          .logoutAllDevices();

      emit(
        state.copyWith(
          status:
              ProfileStatus.success,
        ),
      );

    } on ApiException catch (e) {

      emit(
        state.copyWith(
          status:
              ProfileStatus.error,

          errorMessage:
              e.message,
        ),
      );
    }
  }

  Future<void>
  _onDeleteAccount(
    DeleteAccountEvent event,
    Emitter<ProfileState> emit,
  ) async {

    try {

      emit(
        state.copyWith(
          status:
              ProfileStatus.deleting,
        ),
      );

      await _repository
          .deleteAccount();

      emit(
        state.copyWith(
          status:
              ProfileStatus.success,
        ),
      );

    } on ApiException catch (e) {

      emit(
        state.copyWith(
          status:
              ProfileStatus.error,

          errorMessage:
              e.message,
        ),
      );
    }
  }
}