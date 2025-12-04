import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/home/bloc/banner_bloc.dart';
import 'package:humdard/home/bloc/kyc_overview_bloc.dart';
import 'package:humdard/home/bloc/kyc_overview_state.dart';
import 'package:humdard/home/model/kyc_overview_request_model.dart';
import 'package:humdard/profile/bloc/profile_bloc.dart';
import 'package:humdard/profile/bloc/profile_state.dart' as profile;
import 'package:humdard/profile/model/profile_request_model.dart';
import 'package:humdard/utility/style/colors.dart';
import 'package:humdard/utility/style/font.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';
import 'package:humdard/network_services/app_repository.dart';

class ManagerHomeScreen extends StatefulWidget {
  final Object? argument;
  const ManagerHomeScreen({super.key, required this.argument});

  @override
  State<ManagerHomeScreen> createState() => _ManagerHomeScreenState();
}

class _ManagerHomeScreenState extends State<ManagerHomeScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  var userId = "";
  var name = "";
  var mobileNo = "";
  var memberType = "";
  var profileImage = "";

  late BannerBloc bannerBloc;
  late ProfileBloc profileBloc;
  late KycOverviewBloc kycBloc;

  bool _isProfileLoaded = false;
  bool _isKycLoaded = false;
  int _itemsToShow = 10;

  String selectedCategory = "Select Member Type";
  final List<String> categoryList = [
    "Select Member Type",
    "Wholesales",
    "Sub Stockiest",
    "Retailers"
  ];

  @override
  void initState() {
    super.initState();
    bannerBloc = BlocProvider.of(context);
    profileBloc = BlocProvider.of(context);
    kycBloc = KycOverviewBloc(repository: AppRepository());

    var encodedJson = json.encode(widget.argument);
    var data = json.decode(encodedJson);

    setState(() {
      userId = data[argumentUserId];
      name = data[argumentMemberName];
      mobileNo = data[argumentLoggedInMobileNumber];
      memberType = data[argumentMemberType];
    });

    AppUtil().showProgressbar();
    _profileApi();
    _loadKycOverview();
  }

  void _profileApi() {
    final requestModel = ProfileRequestModel()
      ..token = token
      ..userMobileNo = mobileNo;

    profileBloc.userProfileApi(requestModel, context);
  }

  void _loadKycOverview() {
    final kycRequest = KycOverviewRequestModel()
      ..token = token
      ..loginMobileNo = mobileNo
      ..secondLevelId = "0"
      ..thirdLevelId = "0"
      ..fourthLevelId = "0"
      ..memberType = "";

    kycBloc.fetchKycOverview(kycRequest, context);
  }

  void _dismissLoaderIfAllLoaded() {
    if (_isProfileLoaded && _isKycLoaded) {
      Future.delayed(const Duration(milliseconds: 400), () {
        AppUtil().dismissProgressbar();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(key: scaffoldKey, body: _homeView(context));
  }

  Widget _homeView(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Image.asset(Assets.assetsIcHomeScreen, fit: BoxFit.cover),
            Positioned(
              top: 60,
              left: 10,
              right: 10,
              child: Column(children: [_profileSectionView(context)]),
            ),
            Positioned(
              top: 60,
              right: 10,
              child: GestureDetector(
                onTap: () => BottomBar(
                  context,
                  heading: hintLogoutAccount,
                  title: hintAreYouSure,
                  confirmationTitle: hintDoYouWantToLogout,
                  onSelectCallback: () =>
                      NavigationUtil.intentPushReplacementNamed(
                          context, routeLoginScreen),
                ).show(),
                child: const Icon(Icons.logout_sharp,
                    size: 20, color: kColorCodeFFFFFF),
              ),
            ),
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
                  placeHolderBoxFit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20)
                .copyWith(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _filterDropdown(context),
                const SizedBox(height: 30),
                _kycOverviewSection(context),
                const SizedBox(height: 30),
                //_memberGridSection(context),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _filterDropdown(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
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
                  style: headLine7TextStyleFontSize14(kColorCode000000)),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              selectedCategory = newValue!;
            });
          },
        ),
      ),
    );
  }

  Widget _profileSectionView(BuildContext context) {
    return BlocConsumer<ProfileBloc, profile.ProfileState>(
      builder: (context, state) {
        if (state is profile.ProfileResponse) {
          final response = state.responseModel.response?.elementAt(0);
          return response != null
              ? Column(
            children: [
              Text(response.name ?? "",
                  style: headLine7TextStyleFontSize14(kColorCodeFFFFFF)),
              Text("$hintMemberType : ${response.memberType ?? ""}",
                  style: headLine7TextStyleFontSize14(kColorCodeFFFFFF)),
            ],
          )
              : Container();
        }
        return Container();
      },
      listener: (context, state) {
        if (state is profile.ProfileResponse ||
            state is profile.ErrorState ||
            state is profile.ErrorDataState ||
            state is profile.NoInternetConnection) {
          _isProfileLoaded = true;
          _dismissLoaderIfAllLoaded();
        }
      },
    );
  }

  Widget _kycOverviewSection(BuildContext context) {
    return BlocBuilder<KycOverviewBloc, KycOverviewState>(
      bloc: kycBloc,
      builder: (context, state) {
        if (state is KycOverviewResponseState) {
          _isKycLoaded = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _dismissLoaderIfAllLoaded();
          });

          // ✅ Extract Graph Data
          final graphData = state.responseModel.response?.isNotEmpty == true
              ? state.responseModel.response!.first
              : null;

          if (graphData == null) {
            return const Center(child: Text("No KYC overview data found"));
          }

          // ✅ Parse graph values
          final int totalBETarget =
              int.tryParse(graphData.totalBETargetCount ?? '0') ?? 0;
          final int totalKYCCompleted =
              int.tryParse(graphData.totalKYCCompletedCount ?? '0') ?? 0;
          final int totalApprovedKYC =
              int.tryParse(graphData.totalApprovedKYCcount ?? '0') ?? 0;
          final int totalRejectedKYC =
              int.tryParse(graphData.totalRejectedKYCcount ?? '0') ?? 0;
          final int totalInitiatedKYC =
              int.tryParse(graphData.totalInitiatedKYCcount ?? '0') ?? 0;

          // ✅ Define bar data
          final List<Map<String, dynamic>> kycData = [
            {"title": "KYC Completed", "count": totalKYCCompleted, "color": Colors.orange},
            {"title": "Approved KYC", "count": totalApprovedKYC, "color": Colors.green},
            {"title": "Rejected KYC", "count": totalRejectedKYC, "color": Colors.red},
          ];

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
              border: Border.all(color: Colors.grey.shade300, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("KYC Overview",
                    style: headLine6TextStyleFontSize14(kColorCode000000)),
                const SizedBox(height: 16),

                // ✅ Bar Graph Section
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: kycData.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: _kycBar(
                          item["title"] as String,
                          item["count"] as int,
                          item["color"] as Color,
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 30),

                // ✅ Member grid section below graph
                _memberGridSection(context, state),
              ],
            ),
          );
        }

        if (state is ErrorDataState || state is ErrorState) {
          _isKycLoaded = true;
          _dismissLoaderIfAllLoaded();
          return Center(
            child: Text("Error loading KYC data",
                style: headLine7TextStyleFontSize14(Colors.red)),
          );
        }

        if (state is NoInternetConnection) {
          _isKycLoaded = true;
          _dismissLoaderIfAllLoaded();
          return Center(
            child: Text("No Internet Connection",
                style: headLine7TextStyleFontSize14(Colors.red)),
          );
        }

        return Container();
      },
    );
  }

  Widget _kycBar(String title, int value, Color color) {
    final double barHeight = (value * 2).toDouble().clamp(10.0, 120.0);
    const double maxBarHeight = 200;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          height: maxBarHeight,
          width: 40,
          alignment: Alignment.bottomCenter,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300, width: 1),
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 800),
            height: barHeight,
            width: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withValues(alpha: 0.8),
                  color,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(10)),
              border: Border.all(
                  color: color.withValues(alpha: 0.8), width: 1),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(title,
            style: headLine7TextStyleFontSize12(kColorCode000000),
            textAlign: TextAlign.center),
        const SizedBox(height: 2),
        Text(value.toString(),
            style: headLine7TextStyleFontSize12(kColorCode000000)),
      ],
    );
  }

  Widget _memberGridSection(BuildContext context, KycOverviewResponseState state) {
    final responseList = state.responseModel.response1 ?? [];
    if (responseList.isEmpty) {
      return const Center(child: Text("No member data found"));
    }

    final int totalCount = responseList.length;
    int itemsToShow = _itemsToShow.clamp(0, totalCount);
    final visibleItems = responseList.take(itemsToShow).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Colors.red,
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Members mapped to BE",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 14)),
              Text("Total: $totalCount",
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Table(
              border: TableBorder.all(color: Colors.grey),
              defaultColumnWidth: const IntrinsicColumnWidth(),
              children: [
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    _headerCell("Member Code"),
                    _headerCell("Member Name"),
                    _headerCell("Member Type"),
                    _headerCell("Target"),
                    _headerCell("Slab"),
                    _headerCell("SFA Value"),
                    _headerCell("DH Value"),
                    _headerCell("Achievement %"),
                  ],
                ),
                ...visibleItems.map((m) {
                  return TableRow(children: [
                    _dataCell(m.memberCode ?? "-"),
                    _dataCell(m.memberName ?? "-"),
                    _dataCell(m.memberType ?? "-"),
                    _dataCell(m.beTarget ?? "-"),
                    _dataCell(m.slabName ?? "-"),
                    _dataCell(m.sfaValue ?? "-"),
                    _dataCell(m.dhValue ?? "-"),
                    _dataCell(m.achievement ?? "-"),
                  ]);
                }),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (itemsToShow < totalCount)
          Center(
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _itemsToShow += 10;
                });
              },
              icon: const Icon(Icons.expand_more),
              label: const Text("Load More"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
      ],
    );
  }

  static Widget _headerCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(text,
          style:
          const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
    );
  }

  static Widget _dataCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(text, style: const TextStyle(fontSize: 13)),
    );
  }
}
