import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopery/features/auth/bloc/signup/signup_states.dart';
import 'package:shopery/services/auth_service.dart';
import 'signup_events.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final AuthRepository _authRepository;

  SignUpBloc(this._authRepository) : super(const SignUpState()) {
    on<SignUpSubmitted>(_onSignUpSubmitted);
  }

  Future<void> _onSignUpSubmitted(
    SignUpSubmitted event,
    Emitter<SignUpState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _authRepository.signupco(
        name: event.name,
        email: event.email,
        password: event.password,
        passwordcon: event.passwordcon,
      );
      emit(state.copyWith(isLoading: false, isSuccess: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
