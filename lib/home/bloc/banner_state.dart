import 'package:equatable/equatable.dart';
import 'package:humdard/home/model/banner_response_model.dart';

abstract class BannerState extends Equatable {
  const BannerState();
  @override
  List<Object?> get props => [];
}

class InitialState extends BannerState {}

class LoadingState extends BannerState {}

class BannerResponse extends BannerState {
  final BannerResponseModel responseModel;

  const BannerResponse(this.responseModel);
}

class NoInternetConnection extends BannerState {}

class ErrorDataState extends BannerState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}

class ErrorState extends BannerState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
