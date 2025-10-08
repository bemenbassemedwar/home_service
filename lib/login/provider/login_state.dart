abstract class LoginState {}

class LoginInitState extends LoginState {}

class LoginValidateForm extends LoginState {}

class LoginLoading extends LoginState {}

class LoginError extends LoginState {
  final String message;
  LoginError(this.message);
}

class LoginSuccess extends LoginState {}
