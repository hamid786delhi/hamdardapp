import 'package:equatable/equatable.dart';
import 'package:humdard/enrolment/model/enrolment_response_model.dart';

abstract class EnrolmentState extends Equatable {
  const EnrolmentState();
  @override
  List<Object?> get props => [];
}

class InitialState extends EnrolmentState {}

class LoadingState extends EnrolmentState {}

class EnrolmentResponse extends EnrolmentState {
  final EnrolmentResponseModel responseModel;

  const EnrolmentResponse(this.responseModel);
}


class NoInternetConnection extends EnrolmentState {}

class ErrorDataState extends EnrolmentState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}

class ErrorState extends EnrolmentState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
