import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/support/bloc/support_state.dart';
import 'package:humdard/support/model/link_request_model.dart';
import 'package:humdard/utility/utils/utils.dart';

class SupportBloc extends Cubit<SupportState> {
  final AppRepository repository;
  SupportBloc({required this.repository}) : super(InitialState());

  Future<void> staticLinkApi(
      LinkRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.getStaticUrl(requestModel);

        if (response.errorCode == api0Response) {
          emit(LinkResponse(response));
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
