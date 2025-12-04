import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/document/bloc/document_bloc.dart';
import 'package:humdard/document/bloc/document_state.dart' as document;
import 'package:humdard/generated/assets.dart';
import 'package:humdard/profile/bloc/profile_bloc.dart';
import 'package:humdard/profile/bloc/profile_state.dart';
import 'package:humdard/profile/model/profile_request_model.dart';
import 'package:humdard/profile/model/profile_response_model.dart';
import 'package:humdard/profile/model/update_profile_image_request_model.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';

class ProfileScreen extends StatefulWidget {
  final Object? argument;
  final bool isVisible;
  const ProfileScreen(
      {super.key, required this.argument, required this.isVisible});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();

  var userCodeController = TextEditingController();
  var mobileNoController = TextEditingController();
  var nameController = TextEditingController();
  var regionController = TextEditingController();
  var stateController = TextEditingController();
  var cityController = TextEditingController();

  var userId = "";
  var name = "";
  var mobileNo = "";
  var memberType = "";
  var profileImageName = "";

  late ProfileBloc profileBloc;
  late DocumentBloc documentBloc;

  @override
  void initState() {
    profileBloc = BlocProvider.of(context);
    documentBloc = BlocProvider.of(context);
    var encodedJson = json.encode(widget.argument);
    var data = json.decode(encodedJson);
    super.initState();

    setState(() {
      userId = data[argumentUserId];
      name = data[argumentMemberName];
      mobileNo = data[argumentLoggedInMobileNumber];
      memberType = data[argumentMemberType];
    });

    _profileApi();
  }

  void _profileApi() {
    var requestModel = ProfileRequestModel()
      ..token = token
      ..userMobileNo = mobileNo;

    profileBloc.userProfileApi(requestModel, context);
  }

  void _updateProfileImageApi() {
    var requestModel = UpdateProfileImageRequestModel()
      ..token = token
      ..mobileNo = mobileNo
      ..profileImage = profileImageName;

    profileBloc.updateUserProfileImageApi(requestModel, context);
  }

  void _documentUpload(documentFile, String type) {
    documentBloc.documentUploadApi(documentFile, type, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        backgroundColor: kColorCodeFFFFFF,
        appBar: AppUtil().getAppBarView(context, hintProfile,false),
        body: _profileView(context));
  }

  Widget _profileView(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(builder: (context, state) {
      if (state is ProfileResponse) {
        var response = state.responseModel.response?.elementAt(0);

        return response != null
            ? _profileSectionView(context, response)
            : Container();
      } else {
        return Container();
      }
    }, listener: (context, state) {
      if (state is LoadingState) {
        AppUtil().showProgressbar();
      } else if (state is ErrorState) {
        AppUtil().dismissProgressbar();
      } else if (state is ErrorDataState) {
        AppUtil().dismissProgressbar();
      } else if (state is NoInternetConnection) {
        AppUtil().dismissProgressbar();
      } else if (state is ProfileResponse) {
        var response = state.responseModel.response?.elementAt(0);
        if (response != null) {
          userCodeController.text = response.userCode ?? "";
          mobileNoController.text = response.mobileNo ?? "";
          nameController.text = response.name ?? "";
          regionController.text = response.firstLevelName ?? "";
          stateController.text = response.secondLevelName ?? "";
          cityController.text = response.thirdLevelName ?? "";
        }

        AppUtil().dismissProgressbar();
      } else if (state is UpdateProfileImageResponse) {
        _profileApi();
        AppUtil().dismissProgressbar();
      }
    });
  }

  Widget _profileSectionView(BuildContext context, Response response) {
    return SingleChildScrollView(
        child: Container(
            margin: EdgeInsets.symmetric(
                horizontal: getScreenWidth(context) * 0.03),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                      onTap: () => BottomPicker(context,
                              onSelectCallback: (String base64, File? file) {
                            _documentUpload(file, hintProfileImageFile);
                          }).bottomPickerSheet(context),
                      child: ClipOval(
                        child: ImageWidget(
                            height: 100,
                            width: 100,
                            assetsUrl: response.profileImage ?? "",
                            placeHolder: Assets.assetsIcProfilePlaceHolder,
                            imageBoxFit: BoxFit.cover,
                            placeHolderBoxFit: BoxFit.contain),
                      )),
                  getHeightSpace_10,
                  InputTextField(
                      height: getScreenHeight(context) * 0.08,
                      width: getScreenWidth(context),
                      inputFormatter: const [],
                      hintText: hintUserCode,
                      isEnable: false,
                      isLength: 10,
                      maxLine: 1,
                      textInputType: TextInputType.text,
                      fieldController: userCodeController,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next),
                  InputTextField(
                      height: getScreenHeight(context) * 0.08,
                      width: getScreenWidth(context),
                      inputFormatter: const [],
                      hintText: hintMobileNo,
                      isEnable: false,
                      isLength: 10,
                      maxLine: 1,
                      textInputType: TextInputType.text,
                      fieldController: mobileNoController,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next),
                  InputTextField(
                      height: getScreenHeight(context) * 0.08,
                      width: getScreenWidth(context),
                      inputFormatter: const [],
                      hintText: hintName,
                      isEnable: false,
                      isLength: 10,
                      maxLine: 1,
                      textInputType: TextInputType.text,
                      fieldController: nameController,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next),
                  InputTextField(
                      height: getScreenHeight(context) * 0.08,
                      width: getScreenWidth(context),
                      inputFormatter: const [],
                      hintText: hintRegion,
                      isEnable: false,
                      isLength: 10,
                      maxLine: 1,
                      textInputType: TextInputType.text,
                      fieldController: regionController,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next),
                  InputTextField(
                      height: getScreenHeight(context) * 0.08,
                      width: getScreenWidth(context),
                      inputFormatter: const [],
                      hintText: hintState,
                      isEnable: false,
                      isLength: 10,
                      maxLine: 1,
                      textInputType: TextInputType.text,
                      fieldController: stateController,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next),
                  InputTextField(
                      height: getScreenHeight(context) * 0.08,
                      width: getScreenWidth(context),
                      inputFormatter: const [],
                      hintText: hintCity,
                      isEnable: false,
                      isLength: 10,
                      maxLine: 1,
                      textInputType: TextInputType.text,
                      fieldController: cityController,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next),
                  _documentView(context)
                ])));
  }

  Widget _documentView(BuildContext context) {
    return BlocConsumer<DocumentBloc, document.DocumentState>(
        builder: (context, state) {
      return Container();
    }, listener: (context, state) {
      if (state is document.LoadingState) {
        AppUtil().showProgressbar();
      } else if (state is document.ErrorState) {
        AppUtil().dismissProgressbar();
      } else if (state is document.ErrorDataState) {
        AppUtil().dismissProgressbar();
      } else if (state is document.NoInternetConnection) {
        AppUtil().dismissProgressbar();
      } else if (state is document.DocumentResponse) {
        AppUtil().dismissProgressbar();
        var response = state.responseModel.result?.elementAt(0);
        if (response != null) {
          setState(() {
            if (response.fileFor == hintProfileImageFile) {
              profileImageName = response.fileName ?? "";
            }
          });
          _updateProfileImageApi();
        }
      }
    });
  }
}
