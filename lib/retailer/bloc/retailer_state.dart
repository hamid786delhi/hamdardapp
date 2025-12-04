import 'package:equatable/equatable.dart';
import 'package:humdard/retailer/model/retailer_mobile_status_response_model.dart';

abstract class RetailerState extends Equatable {
  const RetailerState();
  @override
  List<Object?> get props => [];
}

class InitialState extends RetailerState {}

class LoadingState extends RetailerState {}

class RetailerMobileStatusResponse extends RetailerState {
  final RetailerMobileStatusResponseModel responseModel;

  const RetailerMobileStatusResponse(this.responseModel);
}

class NoInternetConnection extends RetailerState {}

class ErrorDataState extends RetailerState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}

class ErrorState extends RetailerState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
