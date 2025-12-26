import 'package:equatable/equatable.dart';

abstract class SignUpEvent extends Equatable {
  const SignUpEvent();
  @override
  List<Object?> get props => [];
}

class SignUpSubmitted extends SignUpEvent {
  final String name;
  final String email;
  final String password;
  final String passwordcon;
  const SignUpSubmitted(this.name, this.email, this.password, this.passwordcon);
}
