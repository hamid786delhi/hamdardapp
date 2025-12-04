import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:humdard/distributor/bloc/distributor_bloc.dart';
import 'package:humdard/distributor/screen/add_distributor_details_screen.dart';
import 'package:humdard/distributor/screen/add_distributor_screen.dart';
import 'package:humdard/distributor/screen/show_distributor_details_screen.dart';
import 'package:humdard/distributor/screen/view_distributor_screen.dart';
import 'package:humdard/document/bloc/document_bloc.dart';
import 'package:humdard/dropdown/bloc/drop_down_bloc.dart';
import 'package:humdard/enrolment/bloc/enrolment_bloc.dart';
import 'package:humdard/home/bloc/banner_bloc.dart';
import 'package:humdard/home/screen/main_screen.dart';
import 'package:humdard/login/bloc/auth_bloc.dart';
import 'package:humdard/login/screen/login_screen.dart';
import 'package:humdard/network_services/apis.dart';
import 'package:humdard/otp/screen/otp_screen.dart';
import 'package:humdard/profile/bloc/profile_bloc.dart';
import 'package:humdard/retailer/bloc/retailer_bloc.dart';
import 'package:humdard/splash/splash_screen.dart';
import 'package:humdard/support/bloc/support_bloc.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DistributorBloc>(
            create: (context) => DistributorBloc(repository: AppRepository())),
        BlocProvider<DocumentBloc>(
            create: (context) => DocumentBloc(repository: AppRepository())),
        BlocProvider<DropDownBloc>(
            create: (context) => DropDownBloc(repository: AppRepository())),
        BlocProvider<EnrolmentBloc>(
            create: (context) => EnrolmentBloc(repository: AppRepository())),
        BlocProvider<BannerBloc>(
            create: (context) => BannerBloc(repository: AppRepository())),
        BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(repository: AppRepository())),
        BlocProvider<ProfileBloc>(
            create: (context) => ProfileBloc(repository: AppRepository())),
        BlocProvider<RetailerBloc>(
            create: (context) => RetailerBloc(repository: AppRepository())),
        BlocProvider<SupportBloc>(
            create: (context) => SupportBloc(repository: AppRepository())),
      ],
      child: MaterialApp(
          title: appReleaseName,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: kColorCodeCB070B),
              useMaterial3: true),
          home: const SplashScreen(),
          builder: EasyLoading.init(),
          onGenerateRoute: (settings) {
            switch (settings.name) {
              case routeLoginScreen:
                return CupertinoPageRoute(builder: (_) => const LoginScreen());

              case routeOtpScreen:
                var obj = settings.arguments;
                return CupertinoPageRoute(
                    builder: (_) => OtpScreen(argument: obj));

              case routeMainScreen:
                var obj = settings.arguments;
                return CupertinoPageRoute(
                    builder: (_) => MainScreen(argument: obj));

              case routeAddDistributorScreen:
                var obj = settings.arguments;
                return CupertinoPageRoute(
                    builder: (_) => AddDistributorScreen(argument: obj));

              case routeAddDistributorDetailsScreen:
                var obj = settings.arguments;
                return CupertinoPageRoute(
                    builder: (_) => AddDistributorDetailsScreen(argument: obj));

                case routeShowDistributorDetailsScreen:
                var obj = settings.arguments;
                return CupertinoPageRoute(
                    builder: (_) => ShowDistributorDetailsScreen(argument: obj));

              case routeViewDistributorScreen:
                var obj = settings.arguments;
                return CupertinoPageRoute(
                    builder: (_) => ViewDistributorScreen(argument: obj));
            }
            return null;
          }),
    );
  }
}
