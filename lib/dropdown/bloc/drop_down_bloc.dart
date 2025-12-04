import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/dropdown/bloc/drop_down_state.dart';
import 'package:humdard/dropdown/model/drop_down_type_request_model.dart';
import 'package:humdard/dropdown/model/hierarchy_drop_down_type_request_model.dart';
import 'package:humdard/dropdown/model/payout_slab_request_model.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/utility/utils/utils.dart';

class DropDownBloc extends Cubit<DropDownState> {
  final AppRepository repository;
  DropDownBloc({required this.repository}) : super(InitialState());

  Future<void> documentTypeApi(
      DropDownTypeRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.documentType(requestModel);

        if (response.errorCode == api0Response) {
          emit(DocumentTypeResponse(response));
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


  Future<void> firmTypeApi(
      DropDownTypeRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.firmType(requestModel);

        if (response.errorCode == api0Response) {
          emit(FirmTypeResponse(response));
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


  Future<void> memberTypeApi(
      DropDownTypeRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.memberType(requestModel);

        if (response.errorCode == api0Response) {
          emit(MemberTypeResponse(response));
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


  Future<void> payoutSlabApi(
      PayoutSlabRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.showPayoutSlab(requestModel);

        if (response.errorCode == api0Response) {
          emit(PayoutSlabResponse(response));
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


  Future<void> userTypeApi(
      DropDownTypeRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.userType(requestModel);

        if (response.errorCode == api0Response) {
          emit(UserTypeResponse(response));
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


  Future<void> regionTypeApi(
      HierarchyDropDownTypeRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.getRegion(requestModel);

        if (response.errorCode == api0Response) {
          emit(RegionTypeResponse(response));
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

  Future<void> stateByRegionApi(
      HierarchyDropDownTypeRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.getStateByRegion(requestModel);

        if (response.errorCode == api0Response) {
          emit(StateByRegionResponse(response));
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

  Future<void> cityByStateRegionApi(
      HierarchyDropDownTypeRequestModel requestModel,
      BuildContext context) async {
    emit(LoadingState());

    var isConnected = await InternetUtil.getInstance().isInternetConnected();

    if (isConnected) {
      try {
        var response = await repository.getCityByStateRegion(requestModel);

        if (response.errorCode == api0Response) {
          emit(CityByStateRegionResponse(response));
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
