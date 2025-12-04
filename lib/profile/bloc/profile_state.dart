import 'package:equatable/equatable.dart';
import 'package:humdard/profile/model/profile_response_model.dart';
import 'package:humdard/profile/model/update_profile_image_response_model.dart';
import 'package:humdard/profile/model/update_profile_response_model.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();
  @override
  List<Object?> get props => [];
}

class InitialState extends ProfileState {}

class LoadingState extends ProfileState {}

class ProfileResponse extends ProfileState {
  final ProfileResponseModel responseModel;

  const ProfileResponse(this.responseModel);
}

class UpdateProfileImageResponse extends ProfileState {
  final UpdateProfileImageResponseModel responseModel;

  const UpdateProfileImageResponse(this.responseModel);
}

class UpdateProfileResponse extends ProfileState {
  final UpdateProfileResponseModel responseModel;

  const UpdateProfileResponse(this.responseModel);
}


class NoInternetConnection extends ProfileState {}

class ErrorDataState extends ProfileState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}

class ErrorState extends ProfileState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
