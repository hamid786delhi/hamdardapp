import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/login/bloc/auth_state.dart';
import 'package:humdard/login/model/login_request_model.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/utility/utils/utils.dart';

class AuthBloc extends Cubit<AuthState> {
  final AppRepository repository;
  AuthBloc({required this.repository}) : super(InitialState());

  Future<void> loginApi(
      LoginRequestModel requestModel, BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.userLogin(requestModel);

        if (response.errorCode == api11Response) {
          emit(LoginResponse(response));
        } else if (response.errorCode == api1Response) {
          emit(LoginResponse(response));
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
