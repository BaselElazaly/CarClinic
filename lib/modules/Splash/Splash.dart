import 'dart:async';
import 'package:cars_project/layout/AppLayout.dart';
import 'package:flutter/material.dart';
import '../../shared/network/local/cashHelper.dart';
import '../../shared/network/remote/dio_helper.dart';
import '../Login/Verfication.dart';
import '../onBoardina/boardina_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigateToNextScreen();
    });
  }

  Future<void> navigateToNextScreen() async {
    await Future.delayed(Duration(seconds: 2));
    print("navigateToNextScreen started");

    // نقرأ الفلاج من الكاش
    final isPendingVerification = CacheHelper.getBool(key: "isPendingVerification") ?? false;
    final isPendingVerificationEmail = CacheHelper.getString(key: "pending_email") ?? '';


    print("isPendingVerification: $isPendingVerification");
    print("isPendingVerificationEmail: $isPendingVerificationEmail");

    if (isPendingVerification) {
      // لو لسه محتاج تفعيل، وده معناه انه سجل قبل كده بس مفعّلش
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => VerificationScreen(isFromSignUp: true, emailText: isPendingVerificationEmail,)));
      return;
    }

    final rememberMe = CacheHelper.getBool(key: "rememberMe");
    print("rememberMe: $rememberMe");
    final accessToken = CacheHelper.getString(key: "accessToken");
    print("accessToken: $accessToken");
    final refreshToken = CacheHelper.getString(key: "refreshToken");
    print("refreshToken: $refreshToken");

    if (rememberMe == true && accessToken != null && refreshToken != null)
    {
      print("Tokens present, validating access token...");
      final isValid = await validateAccessToken(accessToken);
      print("Token valid? $isValid");
      if (isValid) {
        DioHelper.setToken(accessToken);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => AppLayout()));
        return;
      } else {
        print("Token invalid, refreshing...");
        final newTokens = await refreshTokens(refreshToken);
        print("New tokens: $newTokens");
        if (newTokens != null) {
          await CacheHelper.saveString(key: "accessToken", value: newTokens['accessToken']!);
          await CacheHelper.saveString(key: "refreshToken", value: newTokens['refreshToken']!);
          DioHelper.setToken(newTokens['accessToken']!);
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => AppLayout()));
          return;
        } else {
          print("Failed to refresh tokens, navigating to login");
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => BoardinaScreen()));
          return;
        }
      }
    } else {
      print("No tokens or rememberMe false, navigating to onboarding");
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => BoardinaScreen()));
    }
  }

  Future<bool> validateAccessToken(String accessToken) async {
    try {
      final response = await DioHelper.postData(
        url: '/Api/V1/Auth/ValidateToken',
        data: {"accessToken": accessToken},
      );
      return response?.data['succeeded'] ?? false;
    } catch (e) {
      return false;
    }
  }

  Future<Map<String, String>?> refreshTokens(String refreshToken) async {
    try {
      final response = await DioHelper.postData(
        url: '/Api/V1/Auth/RefreshToken',
        data: {"refreshToken": refreshToken},
      );
      if (response?.data['succeeded'] == true) {
        final newAccessToken = response!.data['data']['accessToken'];
        final newRefreshToken = response.data['data']['refreshToken']?['refreshTokenstring'];

        // لو الاتنين null معناه التوكنات لسه صالحة ومش محتاجة تحديث
        if (newAccessToken == null && newRefreshToken == null) {
          // رجع null عشان تعني اننا نستخدم التوكن القديم
          return null;
        }

        // لو في تحديث جديد رجعهم
        return {
          'accessToken': newAccessToken ?? refreshToken, // لو الجديد null خليه زي القديم
          'refreshToken': newRefreshToken ?? refreshToken,
        };
      }
      return null;
    } catch (e) {
      return null;
    }
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
    );
  }
}
