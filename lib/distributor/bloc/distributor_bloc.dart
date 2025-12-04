import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_state.dart';
import 'package:humdard/distributor/model/distributor_enrolment_count_request_model.dart';
import 'package:humdard/distributor/model/show_distributor_request_model.dart';
import 'package:humdard/distributor/model/view_distributor_request_model.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/utility/utils/utils.dart';

class DistributorBloc extends Cubit<DistributorState> {
  final AppRepository repository;
  DistributorBloc({required this.repository}) : super(InitialState());

  Future<void> distributorEnrolmentCountApi(
      DistributorEnrolmentCountRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.distributorEnrolmentCount(requestModel);

        if (response.errorCode == api0Response) {
          emit(DistributorEnrolmentCountResponse(response));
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

  Future<void> showDistributorViaMobileNoApi(
      ShowDistributorRequestModel requestModel, BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response =
            await repository.showDistributorViaMobileNo(requestModel);

        if (response.errorCode == api0Response) {
          emit(ShowDistributorResponse(response));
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

  Future<void> viewDistributorApi(
      ViewDistributorRequestModel requestModel, BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.viewDistributor(requestModel);

        if (response.errorCode == api0Response) {
          emit(ViewDistributorResponse(response));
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
