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
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:dio/dio.dart';

import '../home/model/kyc_overview_response_model.dart';


part 'api_client.g.dart';


@RestApi()
abstract class ApiClient {

 factory ApiClient(Dio dio, {String baseUrl}) =  _ApiClient;


 @POST(ApiUrl.userLoginAPI)
 Future<LoginResponseModel> userLogin(@Body() LoginRequestModel requestModel);

 @POST(ApiUrl.bindDropDownAPI)
 Future<DocumentTypeResponseModel> documentType(@Body() DropDownTypeRequestModel requestModel);

 @POST(ApiUrl.bindDropDownAPI)
 Future<FirmTypeResponseModel> firmType(@Body() DropDownTypeRequestModel requestModel);

 @POST(ApiUrl.bindDropDownAPI)
 Future<MemberTypeResponseModel> memberType(@Body() DropDownTypeRequestModel requestModel);

 @POST(ApiUrl.bindDropDownAPI)
 Future<UserTypeResponseModel> userType(@Body() DropDownTypeRequestModel requestModel);

 @POST(ApiUrl.hierarchyBindDropDownAPI)
 Future<RegionTypeResponseModel> getRegion(@Body() HierarchyDropDownTypeRequestModel requestModel);

 @POST(ApiUrl.hierarchyBindDropDownAPI)
 Future<StateByRegionResponseModel> getStateByRegion(@Body() HierarchyDropDownTypeRequestModel requestModel);

 @POST(ApiUrl.hierarchyBindDropDownAPI)
 Future<CityByStateRegionResponseModel> getCityByStateRegion(@Body() HierarchyDropDownTypeRequestModel requestModel);

 @POST(ApiUrl.viewDistributorAPI)
 Future<ViewDistributorResponseModel> viewDistributor(@Body() ViewDistributorRequestModel requestModel);

 @POST(ApiUrl.distributorEnrolmentCountAPI)
 Future<DistributorEnrolmentCountResponseModel> distributorEnrolmentCount(@Body() DistributorEnrolmentCountRequestModel requestModel);

 @POST(ApiUrl.enrolmentAPI)
 Future<EnrolmentResponseModel> enrolment(@Body() EnrolmentRequestModel requestModel);

 @MultiPart()
 @POST(ApiUrl.uploadDocument)
 Future<DocumentResponseModel> uploadDocument(
     @Part(name: "File") File photo,
     @Part(name: "FileFor") String fileFor);


 @POST(ApiUrl.updateMemberProfileAPI)
 Future<UpdateProfileResponseModel> updateMemberProfile(@Body() UpdateProfileRequestModel requestModel);

 @POST(ApiUrl.showBannerAPI)
 Future<BannerResponseModel> showBanner(@Body() BannerRequestModel requestModel);

 @POST(ApiUrl.showDistributorViaMobileNoAPI)
 Future<ShowDistributorResponseModel> showDistributorViaMobileNo(@Body() ShowDistributorRequestModel requestModel);

 @POST(ApiUrl.updateUserProfileImageAPI)
 Future<UpdateProfileImageResponseModel> updateUserProfileImage(@Body() UpdateProfileImageRequestModel requestModel);

 @POST(ApiUrl.retailerMobileNoStatusAPI)
 Future<RetailerMobileStatusResponseModel> retailerMobileNoStatus(@Body() RetailerMobileStatusRequestModel requestModel);

 @POST(ApiUrl.showPayoutSlabAPI)
 Future<PayoutSlabResponseModel> showPayoutSlab(@Body() PayoutSlabRequestModel requestModel);

 @POST(ApiUrl.getUserProfileAPI)
 Future<ProfileResponseModel> getUserProfile(@Body() ProfileRequestModel requestModel);

 @POST(ApiUrl.getStaticURLAPI)
 Future<LinkResponseModel> getStaticUrl(@Body() LinkRequestModel requestModel);

 @POST(ApiUrl.getShowBarGraphAPI)
 Future<KycOverviewResponseModel> fetchKycOverview(@Body() KycOverviewRequestModel requestModel);


}