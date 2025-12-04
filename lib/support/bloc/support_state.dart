import 'package:equatable/equatable.dart';
import 'package:humdard/support/model/link_response_model.dart';

abstract class SupportState extends Equatable {
  const SupportState();
  @override
  List<Object?> get props => [];
}

class InitialState extends SupportState {}

class LoadingState extends SupportState {}

class LinkResponse extends SupportState {
  final LinkResponseModel responseModel;

  const LinkResponse(this.responseModel);
}


class NoInternetConnection extends SupportState {}

class ErrorDataState extends SupportState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}

class ErrorState extends SupportState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
