import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_state.dart';
import 'package:humdard/distributor/model/view_distributor_request_model.dart';
import 'package:humdard/distributor/screen/distributor_view.dart';
import 'package:humdard/utility/utils/utils.dart';

class ViewDistributorScreen extends StatefulWidget {
  final Object? argument;
  const ViewDistributorScreen({super.key, required this.argument});

  @override
  State<ViewDistributorScreen> createState() => _ViewDistributorScreenState();
}

class _ViewDistributorScreenState extends State<ViewDistributorScreen>
    with SingleTickerProviderStateMixin {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  var userId = "";
  var name = "";
  var mobileNo = "";
  var memberType = "";

  late DistributorBloc distributorBloc;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    distributorBloc = BlocProvider.of(context);

    var encodedJson = json.encode(widget.argument);
    var data = json.decode(encodedJson);

    userId = data[argumentUserId];
    name = data[argumentMemberName];
    mobileNo = data[argumentLoggedInMobileNumber];
    memberType = data[argumentMemberType];

    _tabController = TabController(length: 3, vsync: this);

    // Load initial tab (Wholesale)
    _viewDistributorApi("W");
  }

  /// 🔹 Fetch distributors by MemberType
  void _viewDistributorApi(String memberTypeFilter) {
    var requestModel = ViewDistributorRequestModel()
      ..token = token
      ..distributorId = ""
      ..userId = userId
      ..memberType = memberTypeFilter;

    distributorBloc.viewDistributorApi(requestModel, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppUtil().getAppBarView(context, titleViewRegisterPartner, true),
      body: Column(
        children: [
          // 🔹 Top Filter Tabs
          Container(
            color: const Color(0xFFB71C1C), // dark red header
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              tabs: const [
                Tab(text: 'Wholesale'),
                Tab(text: 'Sub Stockiest'),
                Tab(text: 'Retailer'),
              ],
              onTap: (index) {
                String memberTypeFilter = "";
                if (index == 0) memberTypeFilter = "W";
                if (index == 1) memberTypeFilter = "S";
                if (index == 2) memberTypeFilter = "R";

                _viewDistributorApi(memberTypeFilter);
              },
            ),
          ),

          // 🔹 Distributor List Section
          Expanded(child: _distributorView(context)),
        ],
      ),
    );
  }

  Widget _distributorView(BuildContext context) {
    return BlocConsumer<DistributorBloc, DistributorState>(
      builder: (context, state) {
        if (state is ViewDistributorResponse) {
          var response = state.responseModel.response ?? [];

          if (response.isEmpty) {
            return const Center(
              child: Text(
                "No records found",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: response.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: DistributorView(
                  distributorResponseResult: response[index],
                  onTap: () => response[index].isKYC == requestY
                      ? Navigator.pushNamed(
                    context,
                    routeShowDistributorDetailsScreen,
                    arguments: {
                      argumentUserId: userId,
                      argumentMemberName: name,
                      argumentLoggedInMobileNumber: mobileNo,
                      argumentMobileNumber: response[index].mobileNo,
                      argumentMemberType: memberType
                    },
                  ).then((value) => _viewDistributorApi(memberType))
                      : Navigator.pushNamed(
                    context,
                    routeAddDistributorDetailsScreen,
                    arguments: {
                      argumentUserId: userId,
                      argumentMemberName: name,
                      argumentLoggedInMobileNumber: mobileNo,
                      argumentMobileNumber: response[index].mobileNo,
                      argumentMemberType: memberType
                    },
                  ).then((value) => _viewDistributorApi(memberType)),
                ),
              );
            },
          );
        }

        return const Center(child: CircularProgressIndicator());
      },
      listener: (context, state) {
        if (state is LoadingState) {
          AppUtil().showProgressbar();
        } else if (state is ErrorState ||
            state is ErrorDataState ||
            state is NoInternetConnection) {
          AppUtil().dismissProgressbar();
        } else if (state is ViewDistributorResponse) {
          AppUtil().dismissProgressbar();
        }
      },
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
