import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/support/bloc/support_bloc.dart';
import 'package:humdard/support/bloc/support_state.dart';
import 'package:humdard/support/model/link_request_model.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

class SupportScreen extends StatefulWidget {
  final Object? argument;
  final bool isVisible;
  const SupportScreen({super.key, required this.argument, required this.isVisible});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  late WebViewController _controller;

  var userId = "";
  var name = "";
  var mobileNo = "";
  var memberType = "";

  late SupportBloc supportBloc;

  int _selectedTabIndex = 0;
  final List<String> _tabs = ["Wholesale", "Sub Stockiest", "Retailer"];

  Map<String, String> linkMap = {}; // store API pageTitle: pageName

  @override
  void initState() {
    super.initState();
    supportBloc = BlocProvider.of(context);

    var encodedJson = json.encode(widget.argument);
    var data = json.decode(encodedJson);

    userId = data[argumentUserId];
    name = data[argumentMemberName];
    mobileNo = data[argumentLoggedInMobileNumber];
    memberType = data[argumentMemberType];

    _staticLinkApi();
  }

  void _staticLinkApi() {
    var requestModel = LinkRequestModel()
      ..token = token
      ..loginMobileNo = ""
      ..loginType = "";

    supportBloc.staticLinkApi(requestModel, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppUtil().getAppBarView(context, hintAboutProgram, false),
      body: Column(
        children: [
          // 🔹 Tab Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(_tabs.length, (index) {
                final bool isSelected = _selectedTabIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedTabIndex = index;
                    });
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _tabs[index],
                        style: TextStyle(
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? Colors.black : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 2,
                        width: 60,
                        color: isSelected ? Colors.red : Colors.transparent,
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),

          // 🔹 WebView Section
          Expanded(child: _staticViewLink(context)),
        ],
      ),
    );
  }

  Widget _staticViewLink(BuildContext context) {
    return BlocConsumer<SupportBloc, SupportState>(
      builder: (context, state) {
        if (state is LinkResponse) {
          var response = state.responseModel.response;
          if (response != null) {
            for (var res in response) {
              linkMap[res.pageTitle ?? ""] = res.pageName ?? "";
            }
          }

          // Select link based on tab index
          String link = "";
          switch (_selectedTabIndex) {
            case 0:
              link = linkMap["AboutWholesale"] ?? "";
              break;
            case 1:
              link = linkMap["AboutStockiest"] ?? "";
              break;
            case 2:
              link = linkMap["AboutRetailer"] ?? "";
              break;
          }

          if (link.isNotEmpty) {
            return _showView(link, context);
          } else {
            return const Center(child: Text("No link found"));
          }
        } else if (state is NoInternetConnection) {
          return const Center(
            heightFactor: 2,
            child: GenericErrorWidget(
              assetImage: Assets.assetsIcNoInternet,
              errorText: checkInternetConnection,
            ),
          );
        } else if (state is ErrorState) {
          return Center(
            heightFactor: 2,
            child: GenericErrorWidget(
              assetImage: Assets.assetsIcNetworkError,
              errorText: state.errorMsg,
            ),
          );
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
      listener: (context, state) {},
    );
  }

  Widget _showView(String link, BuildContext context) {
    PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    WebViewController controller = WebViewController.fromPlatformCreationParams(params);
    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..clearCache()
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            debugPrint('WebView loading: $progress%');
          },
          onPageStarted: (String url) => debugPrint('Start: $url'),
          onPageFinished: (String url) => debugPrint('Finish: $url'),
          onNavigationRequest: (NavigationRequest request) {
            if (request.url != link) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(link));

    if (controller.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      (controller.platform as AndroidWebViewController)
          .setMediaPlaybackRequiresUserGesture(false);
    }

    _controller = controller;

    return Container(
      margin: EdgeInsets.only(top: getScreenHeight(context) * 0.02),
      width: getScreenWidth(context),
      child: WebViewWidget(controller: _controller),
    );
  }
}
