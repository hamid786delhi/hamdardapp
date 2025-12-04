import 'dart:io';

import 'package:humdard/distributor/model/show_distributor_request_model.dart';
import 'package:humdard/distributor/model/show_distributor_response_model.dart';
import 'package:humdard/distributor/model/view_distributor_request_model.dart';
import 'package:humdard/distributor/model/view_distributor_response_model.dart';
import 'package:humdard/document/model/document_response_model.dart';
import 'package:humdard/dropdown/model/city_by_state_region_response_model.dart';
import 'package:humdard/dropdown/model/document_type_response_model.dart';
import 'package:humdard/dropdown/model/drop_down_type_request_model.dart';
import 'package:humdard/dropdown/model/firm_type_response_model.dart';
import 'package:humdard/dropdown/model/hierarchy_drop_down_type_request_model.dart';
import 'package:humdard/dropdown/model/member_type_response_model.dart';
import 'package:humdard/dropdown/model/payout_slab_request_model.dart';
import 'package:humdard/dropdown/model/payout_slab_response_model.dart';
import 'package:humdard/dropdown/model/region_type_response_model.dart';
import 'package:humdard/dropdown/model/state_by_region_response_model.dart';
import 'package:humdard/dropdown/model/user_type_response_model.dart';
import 'package:humdard/distributor/model/distributor_enrolment_count_request_model.dart';
import 'package:humdard/distributor/model/distributor_enrolment_count_response_model.dart';
import 'package:humdard/enrolment/model/enrolment_request_model.dart';
import 'package:humdard/enrolment/model/enrolment_response_model.dart';
import 'package:humdard/home/model/banner_request_model.dart';
import 'package:humdard/home/model/banner_response_model.dart';
import 'package:humdard/home/model/kyc_overview_request_model.dart';
import 'package:humdard/login/model/login_request_model.dart';
import 'package:humdard/login/model/login_response_model.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/profile/model/profile_request_model.dart';
import 'package:humdard/profile/model/profile_response_model.dart';
import 'package:humdard/profile/model/update_profile_image_request_model.dart';
import 'package:humdard/profile/model/update_profile_image_response_model.dart';
import 'package:humdard/profile/model/update_profile_request_model.dart';
import 'package:humdard/profile/model/update_profile_response_model.dart';
import 'package:humdard/retailer/model/retailer_mobile_status_request_model.dart';
import 'package:humdard/retailer/model/retailer_mobile_status_response_model.dart';
import 'package:humdard/support/model/link_request_model.dart';
import 'package:humdard/support/model/link_response_model.dart';



class AppRepository  {
  late ApiClient _apiRequest;

  AppRepository() {
    _apiRequest = ApiClient(DioConfig.getInstance().getDio());
  }

  Future<LoginResponseModel> userLogin(LoginRequestModel requestModel) async {
    return await _apiRequest.userLogin(requestModel);
  }

  Future<DocumentTypeResponseModel> documentType(DropDownTypeRequestModel requestModel) async {
    return await _apiRequest.documentType(requestModel);
  }

  Future<FirmTypeResponseModel> firmType(DropDownTypeRequestModel requestModel) async {
    return await _apiRequest.firmType(requestModel);
  }

  Future<MemberTypeResponseModel> memberType(DropDownTypeRequestModel requestModel) async {
    return await _apiRequest.memberType(requestModel);
  }

  Future<UserTypeResponseModel> userType(DropDownTypeRequestModel requestModel) async {
    return await _apiRequest.userType(requestModel);
  }

  Future<RegionTypeResponseModel> getRegion(HierarchyDropDownTypeRequestModel requestModel) async {
    return await _apiRequest.getRegion(requestModel);
  }

  Future<StateByRegionResponseModel> getStateByRegion(HierarchyDropDownTypeRequestModel requestModel) async {
    return await _apiRequest.getStateByRegion(requestModel);
  }

  Future<CityByStateRegionResponseModel> getCityByStateRegion(HierarchyDropDownTypeRequestModel requestModel) async {
    return await _apiRequest.getCityByStateRegion(requestModel);
  }

 Future<DistributorEnrolmentCountResponseModel> distributorEnrolmentCount(DistributorEnrolmentCountRequestModel requestModel) async {
    return await _apiRequest.distributorEnrolmentCount(requestModel);
  }

  Future<EnrolmentResponseModel> enrolment(EnrolmentRequestModel requestModel) async {
    return await _apiRequest.enrolment(requestModel);
  }

  Future<DocumentResponseModel> uploadDocument(File photo, String fileFor) async {
    return await _apiRequest.uploadDocument(photo, fileFor);
  }

  Future<UpdateProfileResponseModel> updateMemberProfile(UpdateProfileRequestModel requestModel) async {
    return await _apiRequest.updateMemberProfile(requestModel);
  }

  Future<ViewDistributorResponseModel> viewDistributor(ViewDistributorRequestModel requestModel) async {
    return await _apiRequest.viewDistributor(requestModel);
  }

  Future<BannerResponseModel> showBanner(BannerRequestModel requestModel) async {
    return await _apiRequest.showBanner(requestModel);
  }

  Future<ShowDistributorResponseModel> showDistributorViaMobileNo(ShowDistributorRequestModel requestModel) async {
    return await _apiRequest.showDistributorViaMobileNo(requestModel);
  }

  Future<UpdateProfileImageResponseModel> updateUserProfileImage(UpdateProfileImageRequestModel requestModel) async {
    return await _apiRequest.updateUserProfileImage(requestModel);
  }

  Future<RetailerMobileStatusResponseModel> retailerMobileNoStatus(RetailerMobileStatusRequestModel requestModel) async {
    return await _apiRequest.retailerMobileNoStatus(requestModel);
  }


  Future<PayoutSlabResponseModel> showPayoutSlab(PayoutSlabRequestModel requestModel)async {
    return await _apiRequest.showPayoutSlab(requestModel);
  }

  Future<ProfileResponseModel> getUserProfile(ProfileRequestModel requestModel) async {
    return await _apiRequest.getUserProfile(requestModel);
  }

  Future<LinkResponseModel> getStaticUrl(LinkRequestModel requestModel) async {
    return await _apiRequest.getStaticUrl(requestModel);
  }

  Future fetchKycOverview(KycOverviewRequestModel requestModel ) async {

    return await _apiRequest.fetchKycOverview(requestModel);

  }

}
