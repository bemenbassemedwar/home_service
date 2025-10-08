import 'package:equatable/equatable.dart';

abstract class SignupState extends Equatable {
  const SignupState();
  @override
  List<Object?> get props => [];
}

class SignupInitState extends SignupState {}

class SignupValidateForm extends SignupState {}

class SignupLoading extends SignupState {}

class SignupError extends SignupState {
  final String message;
  const SignupError(this.message);
  @override
  List<Object?> get props => [message];
}

class SignupSuccess extends SignupState {}
