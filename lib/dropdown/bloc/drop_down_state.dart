import 'package:equatable/equatable.dart';
import 'package:humdard/dropdown/model/city_by_state_region_response_model.dart';
import 'package:humdard/dropdown/model/document_type_response_model.dart';
import 'package:humdard/dropdown/model/firm_type_response_model.dart';
import 'package:humdard/dropdown/model/member_type_response_model.dart';
import 'package:humdard/dropdown/model/payout_slab_response_model.dart';
import 'package:humdard/dropdown/model/region_type_response_model.dart';
import 'package:humdard/dropdown/model/state_by_region_response_model.dart';
import 'package:humdard/dropdown/model/user_type_response_model.dart';

abstract class DropDownState extends Equatable {
  const DropDownState();
  @override
  List<Object?> get props => [];
}

class InitialState extends DropDownState {}

class LoadingState extends DropDownState {}

class DocumentTypeResponse extends DropDownState {
  final DocumentTypeResponseModel responseModel;

  const DocumentTypeResponse(this.responseModel);
}

class FirmTypeResponse extends DropDownState {
  final FirmTypeResponseModel responseModel;

  const FirmTypeResponse(this.responseModel);
}

class MemberTypeResponse extends DropDownState {
  final MemberTypeResponseModel responseModel;

  const MemberTypeResponse(this.responseModel);
}

class PayoutSlabResponse extends DropDownState {
  final PayoutSlabResponseModel responseModel;

  const PayoutSlabResponse(this.responseModel);
}

class UserTypeResponse extends DropDownState {
  final UserTypeResponseModel responseModel;

  const UserTypeResponse(this.responseModel);
}

class RegionTypeResponse extends DropDownState {
  final RegionTypeResponseModel responseModel;

  const RegionTypeResponse(this.responseModel);
}

class StateByRegionResponse extends DropDownState {
  final StateByRegionResponseModel responseModel;

  const StateByRegionResponse(this.responseModel);
}

class CityByStateRegionResponse extends DropDownState {
  final CityByStateRegionResponseModel responseModel;

  const CityByStateRegionResponse(this.responseModel);
}

class NoInternetConnection extends DropDownState {}

class ErrorDataState extends DropDownState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}

class ErrorState extends DropDownState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
