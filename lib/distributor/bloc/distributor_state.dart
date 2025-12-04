import 'package:equatable/equatable.dart';
import 'package:humdard/distributor/model/distributor_enrolment_count_response_model.dart';
import 'package:humdard/distributor/model/show_distributor_response_model.dart';
import 'package:humdard/distributor/model/view_distributor_response_model.dart';

abstract class DistributorState extends Equatable {
  const DistributorState();
  @override
  List<Object?> get props => [];
}

class InitialState extends DistributorState {}

class LoadingState extends DistributorState {}

class DistributorEnrolmentCountResponse extends DistributorState {
  final DistributorEnrolmentCountResponseModel responseModel;

  const DistributorEnrolmentCountResponse(this.responseModel);
}

class ShowDistributorResponse extends DistributorState {
  final ShowDistributorResponseModel responseModel;

  const ShowDistributorResponse(this.responseModel);
}

class ViewDistributorResponse extends DistributorState {
  final ViewDistributorResponseModel responseModel;

  const ViewDistributorResponse(this.responseModel);
}

class NoInternetConnection extends DistributorState {}

class ErrorDataState extends DistributorState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}

class ErrorState extends DistributorState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
