import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(
      this._authRepository,
      ) : super(
    const AuthState(),
  ) {
    on<CheckAuthStatusEvent>(
      _onCheckAuthStatus,
    );

    on<SendOtpEvent>(
      _onSendOtp,
    );

    on<VerifyOtpEvent>(
      _onVerifyOtp,
    );

    on<LogoutEvent>(
      _onLogout,
    );
  }

  final AuthRepository _authRepository;

  Future<void> _onCheckAuthStatus(
      CheckAuthStatusEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(
      state.copyWith(
        status: AuthStatus.loading,
      ),
    );

    try {
      final bool isLoggedIn =
      await _authRepository.isLoggedIn();

      if (isLoggedIn) {
        emit(
          state.copyWith(
            status:
            AuthStatus.authenticated,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status:
            AuthStatus
                .unauthenticated,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage:
          e.toString().replaceFirst(
            'Exception: ',
            '',
          ),
        ),
      );
    }
  }

  Future<void> _onSendOtp(
      SendOtpEvent event,
      Emitter<AuthState> emit,
      ) async {
    try {
      emit(
        state.copyWith(
          status: AuthStatus.loading,
          clearError: true,
        ),
      );

      await _authRepository.sendOtp(
        phoneNumber:
        event.phoneNumber,
      );

      emit(
        state.copyWith(
          status: AuthStatus.otpSent,
          phoneNumber:
          event.phoneNumber,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage:
          e.toString().replaceFirst(
            'Exception: ',
            '',
          ),
        ),
      );
    }
  }

  Future<void> _onVerifyOtp(
      VerifyOtpEvent event,
      Emitter<AuthState> emit,
      ) async {
    try {
      emit(
        state.copyWith(
          status: AuthStatus.loading,
          clearError: true,
        ),
      );

      await _authRepository.verifyOtp(
        phoneNumber:
        event.phoneNumber,
        otp: event.otp,
      );

      emit(
        state.copyWith(
          status:
          AuthStatus.authenticated,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage:
          e.toString().replaceFirst(
            'Exception: ',
            '',
          ),
        ),
      );
    }
  }

  Future<void> _onLogout(
      LogoutEvent event,
      Emitter<AuthState> emit,
      ) async {
    try {
      await _authRepository.logout();

      emit(
        state.copyWith(
          status:
          AuthStatus
              .unauthenticated,
          clearError: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage:
          e.toString().replaceFirst(
            'Exception: ',
            '',
          ),
        ),
      );
    }
  }
}