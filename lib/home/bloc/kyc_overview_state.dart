import 'package:equatable/equatable.dart';
import 'package:humdard/home/model/kyc_overview_response_model.dart';

abstract class KycOverviewState extends Equatable {
  const KycOverviewState();

  @override
  List<Object?> get props => [];
}

class InitialState extends KycOverviewState {}

class LoadingState extends KycOverviewState {}

class KycOverviewResponseState extends KycOverviewState {
  final KycOverviewResponseModel responseModel;

  const KycOverviewResponseState(this.responseModel);

  @override
  List<Object?> get props => [responseModel];
}

class NoInternetConnection extends KycOverviewState {}

class ErrorDataState extends KycOverviewState {
  final String errorMsg;

  const ErrorDataState(this.errorMsg);

  @override
  List<Object?> get props => [errorMsg];
}

class ErrorState extends KycOverviewState {
  final String errorMsg;

  const ErrorState(this.errorMsg);

  @override
  List<Object?> get props => [errorMsg];
}
