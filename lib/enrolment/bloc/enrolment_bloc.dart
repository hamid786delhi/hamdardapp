import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/enrolment/bloc/enrolment_state.dart';
import 'package:humdard/enrolment/model/enrolment_request_model.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/utility/utils/utils.dart';

class EnrolmentBloc extends Cubit<EnrolmentState> {
  final AppRepository repository;
  EnrolmentBloc({required this.repository}) : super(InitialState());

  Future<void> enrolmentApi(
      EnrolmentRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.enrolment(requestModel);

        if (response.errorCode == api0Response) {
          emit(EnrolmentResponse(response));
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
