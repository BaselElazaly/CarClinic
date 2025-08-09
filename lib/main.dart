
import 'package:cars_project/modules/onBoardina/boardina_screen.dart';
import 'package:cars_project/shared/bloc_observer.dart';
import 'package:cars_project/shared/cubit/cubit.dart';
import 'package:cars_project/shared/network/local/cashHelper.dart';
import 'package:cars_project/shared/network/remote/dio_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'modules/Splash/Splash.dart';





void main() async {
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  //final prefs = await SharedPreferences.getInstance();
  //await prefs.setString('token', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJodHRwOi8vc2NoZW1hcy54bWxzb2FwLm9yZy93cy8yMDA1LzA1L2lkZW50aXR5L2NsYWltcy9uYW1lIjoic3RyaW5nMSIsImh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzLzIwMDUvMDUvaWRlbnRpdHkvY2xhaW1zL25hbWVpZGVudGlmaWVyIjoiYWI1ZTdlZTYtNWEzZC00NmIxLWE1OGUtNWEyNWEwYzdkZDM0IiwianRpIjoiNzVjNmI4OTUtNWY3YS00MzM5LTgxNDEtNDczOTBhMmQyMTM3IiwiaHR0cDovL3NjaGVtYXMubWljcm9zb2Z0LmNvbS93cy8yMDA4LzA2L2lkZW50aXR5L2NsYWltcy9yb2xlIjoiRmFybWVyIiwiZXhwIjoxNzgzMjg0Njg4LCJpc3MiOiJodHRwczovL2xvY2FsaG9zdDo3MTIyIiwiYXVkIjoiaHR0cHM6Ly9sb2NhbGhvc3Q6NzEyMiJ9.axmaTevNQEbE2ELByxXeGg-bDdFSCjJ5CI0EdT9VM6U');
  Bloc.observer = MyBlocObserver();
  DioHelper.init();
  await CacheHelper.init();
  runApp(
    BlocProvider(
      create: (context) => AppCubit(),
      child: MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();
    return MaterialApp(
      locale: const Locale('ar', 'US'), // بدل 'ar', 'EG'
      supportedLocales: const [
        Locale('ar', 'US'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'GE',
        textSelectionTheme:  TextSelectionThemeData(
          cursorColor: Color(0xFF64748B), // لون المؤشر
          selectionColor: Color(0xFF64748B).withOpacity(0.3), // لون التحديد
          selectionHandleColor: Color(0xFF64748B), // لون handles التحديد
        ),
      ),
      debugShowCheckedModeBanner: false,
      navigatorObservers: [routeObserver],
      home: SplashScreen(),
    );
  }
}
