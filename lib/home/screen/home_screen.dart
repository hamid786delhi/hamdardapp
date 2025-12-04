import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_state.dart';
import 'package:humdard/distributor/model/distributor_enrolment_count_request_model.dart';
import 'package:humdard/distributor/model/distributor_enrolment_count_response_model.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/home/bloc/banner_bloc.dart';
import 'package:humdard/home/bloc/banner_state.dart' as banner;
import 'package:humdard/home/model/banner_request_model.dart';
import 'package:humdard/profile/bloc/profile_bloc.dart';
import 'package:humdard/profile/bloc/profile_state.dart' as profile;
import 'package:humdard/profile/model/profile_request_model.dart';
import 'package:humdard/utility/style/colors.dart';
import 'package:humdard/utility/style/font.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';

class HomeScreen extends StatefulWidget {
  final Object? argument;
  const HomeScreen({super.key, required this.argument});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();

  var userId = "";
  var name = "";
  var mobileNo = "";
  var memberType = "";
  var profileImage = "";

  var distributorEnrolmentCount = DistributorEnrolmentCountResponseModel();

  late DistributorBloc distributorBloc;
  late BannerBloc bannerBloc;
  late ProfileBloc profileBloc;

  // 🔹 Dropdown setup (only for Business Executive)
  String selectedCategory = "Choose Member Type";
  final List<String> categoryList = [
    "Choose Member Type",
    "Wholesales",
    "Sub Stockiest",
    "Retailers"
  ];

  @override
  void initState() {
    distributorBloc = BlocProvider.of(context);
    bannerBloc = BlocProvider.of(context);
    profileBloc = BlocProvider.of(context);
    var encodedJson = json.encode(widget.argument);
    var data = json.decode(encodedJson);
    super.initState();

    setState(() {
      userId = data[argumentUserId];
      name = data[argumentMemberName];
      mobileNo = data[argumentLoggedInMobileNumber];
      memberType = data[argumentMemberType];
    });

    distributorCountApi();
    _profileApi();
  }

  void _profileApi() {
    var requestModel = ProfileRequestModel()
      ..token = token
      ..userMobileNo = mobileNo;

    profileBloc.userProfileApi(requestModel, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(key: scaffoldKey, body: _homeView(context));
  }

  Widget _homeView(BuildContext context) {
    return Column(children: [
      Stack(clipBehavior: Clip.none, children: [
        Image.asset(Assets.assetsIcHomeScreen, fit: BoxFit.cover),
        Positioned(
            top: 60,
            left: 10,
            right: 10,
            child: Column(children: [
              _profileSectionView(context),
            ])),
        Positioned(
            top: 60,
            right: 10,
            child: GestureDetector(
                onTap: () => BottomBar(context,
                    heading: hintLogoutAccount,
                    title: hintAreYouSure,
                    confirmationTitle: hintDoYouWantToLogout,
                    onSelectCallback: () => NavigationUtil.intentPushReplacementNamed(
                        context, routeLoginScreen)).show(),
                child: const Icon(Icons.logout_sharp,
                    size: 20, color: kColorCodeFFFFFF))),
        Positioned(
            top: 150,
            left: 125,
            right: 125,
            child: ClipOval(
                child: ImageWidget(
                    height: 100,
                    width: 100,
                    assetsUrl: profileImage,
                    placeHolder: Assets.assetsIcProfilePlaceHolder,
                    imageBoxFit: BoxFit.cover,
                    placeHolderBoxFit: BoxFit.contain)))
      ]),
      Expanded(
          child: SingleChildScrollView(
              child: Column(children: [
                Container(
                    margin:
                    EdgeInsets.symmetric(horizontal: getScreenWidth(context) * 0.03),
                    child: _bannerView(context)),

                // 🟢 Dropdown only visible for Business Executive
                if (memberType == "Bussiness Executive")

                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: kColorCodeGray),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedCategory,
                              isExpanded: true,
                              icon: const Icon(Icons.arrow_drop_down),
                              items: categoryList.map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value,
                                      style:
                                      headLine7TextStyleFontSize14(kColorCode000000)),
                                );
                              }).toList(),
                              onChanged: (newValue) {
                                setState(() {
                                  selectedCategory = newValue!;
                                });
                                if (selectedCategory != "Choose Member Type") {
                                  distributorCountApiByCategory(selectedCategory);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                getHeightSpace_10,
                _distributorCountView(context),
                getHeightSpace_50,
                Text(hintQuickAccess,
                    style: headLine5TextStyleFontSize14(kColorCode000000)),
                getHeightSpace_10,
                _quickAccessView(context),
                getHeightSpace_50,
                getHeightSpace_50
              ])))
    ]);
  }

  Widget _profileSectionView(BuildContext context) {
    return BlocConsumer<ProfileBloc, profile.ProfileState>(
      builder: (context, state) {
        if (state is profile.ProfileResponse) {
          var response = state.responseModel.response?.elementAt(0);
          return response != null
              ? Column(children: [
            Text(response.name ?? "",
                style: headLine7TextStyleFontSize14(kColorCodeFFFFFF)),
            Text("$hintMemberType : ${response.memberType ?? ""}",
                style: headLine7TextStyleFontSize14(kColorCodeFFFFFF)),
          ])
              : Container();
        } else {
          return Container();
        }
      },
      listener: (context, state) {
        if (state is profile.LoadingState) {
          AppUtil().showProgressbar();
        } else if (state is profile.ErrorState ||
            state is profile.ErrorDataState ||
            state is profile.NoInternetConnection) {
          AppUtil().dismissProgressbar();
        } else if (state is profile.ProfileResponse) {
          var response = state.responseModel.response?.elementAt(0);
          if (response != null) {
            setState(() {
              profileImage = response.profileImage ?? "";
            });
          }
          AppUtil().dismissProgressbar();
        }
      },
    );
  }

  Widget _bannerView(BuildContext context) {
    return BlocConsumer<BannerBloc, banner.BannerState>(
      builder: (context, state) {
        if (state is banner.BannerResponse) {
          var response = state.responseModel.response;
          return response != null
              ? CarouselSlider.builder(
            options: CarouselOptions(
              height: 180,
              viewportFraction: 0.98,
              enableInfiniteScroll: true,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 4),
              autoPlayAnimationDuration: const Duration(milliseconds: 1000),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
            ),
            itemCount: response.length,
            itemBuilder: (BuildContext context, int index, int realIndex) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ImageWidget(
                        height: 180,
                        width: getScreenWidth(context),
                        assetsUrl: response[index].bannerImage ?? "",
                        placeHolder: Assets.assetsIcPlaceHolder,
                        imageBoxFit: BoxFit.cover,
                        placeHolderBoxFit: BoxFit.contain,
                      ),
                      // Optional dark overlay for contrast
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.15),
                              Colors.transparent,
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          )
              : const SizedBox.shrink();
        } else {
          return const SizedBox.shrink();
        }
      },
      listener: (context, state) {
        if (state is banner.LoadingState) {
          AppUtil().showProgressbar();
        } else {
          AppUtil().dismissProgressbar();
        }
      },
    );
  }

  Widget _distributorCountView(BuildContext context) {
    return BlocConsumer<DistributorBloc, DistributorState>(
      builder: (context, state) {
        var response = distributorEnrolmentCount.response?.elementAt(0);
        if (response == null) return Container();

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TabItem(
              assetImage: '',
              count: response.distributorsEnolled ?? "",
              text: hintDistributorEnrolled,
              title: hintCurrentMonth,
              isCircle: false,
              onTap: () {},
            ),
            TabItem(
              assetImage: '',
              count: response.enrolmentTarget ?? "",
              text: hintTarget,
              title: '',
              isCircle: false,
              onTap: () {},
            ),
          ],
        );
      },
      listener: (context, state) {
        if (state is LoadingState) {
          AppUtil().showProgressbar();
        } else if (state is DistributorEnrolmentCountResponse) {
          setState(() {
            distributorEnrolmentCount = state.responseModel;
          });
          AppUtil().dismissProgressbar();
        } else {
          AppUtil().dismissProgressbar();
        }
      },
    );
  }

  Widget _quickAccessView(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
      TabItem(
          assetImage: Assets.assetsIcAddDistributor,
          count: "",
          text: hintRegisterPartner,
          title: '',
          isCircle: true,
          onTap: () => NavigationUtil.intentPushNamedWithData(
              context, routeAddDistributorScreen, <String, String>{
            argumentUserId: userId,
            argumentMemberName: name,
            argumentLoggedInMobileNumber: mobileNo,
            argumentMemberType: memberType
          })),
      TabItem(
          assetImage: Assets.assetsIcViewDistributor,
          count: "",
          text: hintViewRegisterPartner,
          title: '',
          isCircle: true,
          onTap: () => NavigationUtil.intentPushNamedWithData(
              context, routeViewDistributorScreen, <String, String>{
            argumentUserId: userId,
            argumentMemberName: name,
            argumentLoggedInMobileNumber: mobileNo,
            argumentMemberType: memberType
          }))
    ]);
  }

  void distributorCountApi() {
    var requestModel = DistributorEnrolmentCountRequestModel();
    requestModel.token = token;
    requestModel.mobileNo = mobileNo;
    requestModel.memberType = memberType; // ✅ FIXED: Add this line

    distributorBloc.distributorEnrolmentCountApi(requestModel, context);
    bannerApi();
  }

  void distributorCountApiByCategory(String selectedCategory) {
    String memberTypeCode = "";

    if (selectedCategory == "Wholesales") {
      memberTypeCode = "W";
    } else if (selectedCategory == "Sub Stockiest") {
      memberTypeCode = "S";
    } else if (selectedCategory == "Retailers") {
      memberTypeCode = "R";
    }

    var requestModel = DistributorEnrolmentCountRequestModel();
    requestModel.token = token;
    requestModel.mobileNo = mobileNo;
    requestModel.memberType = memberTypeCode; // ✅ added support

    distributorBloc.distributorEnrolmentCountApi(requestModel, context);
  }

  void bannerApi() {
    var requestModel = BannerRequestModel();
    requestModel.token = token;
    requestModel.mobileNo = mobileNo;
    bannerBloc.bannerApi(requestModel, context);
  }
}
