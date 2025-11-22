abstract class AuthStates {}

class AuthInitial extends AuthStates {}

class CurrentUserChanged extends AuthStates {}

class LoginLoadingState extends AuthStates {}

class LoginSuccess extends AuthStates {}

class LoginError extends AuthStates {
  final String message;

  LoginError(this.message);
}

class RegisterLoadingState extends AuthStates {}

class RegisterSuccess extends AuthStates {}

class RegisterError extends AuthStates {
  final String message;

  RegisterError(this.message);
}
