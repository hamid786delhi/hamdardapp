import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/retailer/bloc/retailer_state.dart';
import 'package:humdard/retailer/model/retailer_mobile_status_request_model.dart';
import 'package:humdard/utility/utils/utils.dart';

class RetailerBloc extends Cubit<RetailerState> {
  final AppRepository repository;
  RetailerBloc({required this.repository}) : super(InitialState());



  Future<void> retailerMobileStatusApi(
      RetailerMobileStatusRequestModel requestModel, BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.retailerMobileNoStatus(requestModel);

        if (response.errorCode == api11Response) {
          emit(RetailerMobileStatusResponse(response));
        } else if (response.errorCode == api0Response) {
          emit(RetailerMobileStatusResponse(response));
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
