import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/profile/bloc/profile_state.dart';
import 'package:humdard/profile/model/profile_request_model.dart';
import 'package:humdard/profile/model/update_profile_image_request_model.dart';
import 'package:humdard/profile/model/update_profile_request_model.dart';
import 'package:humdard/utility/utils/utils.dart';

class ProfileBloc extends Cubit<ProfileState> {
  final AppRepository repository;
  ProfileBloc({required this.repository}) : super(InitialState());

  Future<void> userProfileApi(
      ProfileRequestModel requestModel, BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.getUserProfile(requestModel);

        if (response.errorCode == api1Response) {
          emit(ProfileResponse(response));
        } else {
          var errorMsg = response.errorMessage;
          if (errorMsg != null) {
            emit(ErrorDataState(errorMsg));
          }
        }
      } on DioException catch (e) {
        if (!context.mounted) return;
        emit(ErrorState(DioExceptions.fromDioError(e).toString()));
      }
    } else {
      emit(NoInternetConnection());
    }
  }

  Future<void> updateUserProfileImageApi(
      UpdateProfileImageRequestModel requestModel, BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.updateUserProfileImage(requestModel);

        if (response.errorCode == api1Response) {
          emit(UpdateProfileImageResponse(response));
        } else {
          var errorMsg = response.errorMessage;
          if (errorMsg != null) {
            emit(ErrorDataState(errorMsg));
          }
        }
      } on DioException catch (e) {
        if (!context.mounted) return;
        emit(ErrorState(DioExceptions.fromDioError(e).toString()));
      }
    } else {
      emit(NoInternetConnection());
    }
  }

  Future<void> updateMemberProfileApi(
      UpdateProfileRequestModel requestModel, BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.updateMemberProfile(requestModel);

        if (response.errorCode == api0Response) {
          emit(UpdateProfileResponse(response));
        } else {
          var errorMsg = response.errorMessage;
          if (errorMsg != null) {
            emit(ErrorDataState(errorMsg));
          }
        }
      } on DioException catch (e) {
        if (!context.mounted) return;
        emit(ErrorState(DioExceptions.fromDioError(e).toString()));
      }
    } else {
      emit(NoInternetConnection());
    }
  }
}
