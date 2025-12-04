import 'package:equatable/equatable.dart';
import 'package:humdard/login/model/login_response_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class InitialState extends AuthState {}

class LoadingState extends AuthState {
}

class LoginResponse extends AuthState{
  final LoginResponseModel responseModel;

  const LoginResponse(this.responseModel);

}
class NoInternetConnection extends AuthState {
}
class ErrorDataState extends AuthState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}
class ErrorState extends AuthState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
