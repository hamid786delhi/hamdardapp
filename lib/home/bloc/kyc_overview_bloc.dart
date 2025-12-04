import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/home/bloc/kyc_overview_state.dart';
import 'package:humdard/home/model/kyc_overview_request_model.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/utility/utils/utils.dart';

class KycOverviewBloc extends Cubit<KycOverviewState> {
  final AppRepository repository;

  KycOverviewBloc({required this.repository}) : super(InitialState());

  Future<void> fetchKycOverview(
      KycOverviewRequestModel requestModel, BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.fetchKycOverview(requestModel);

        if (response.errorCode == api0Response) {
          emit(KycOverviewResponseState(response));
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
