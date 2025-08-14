import 'package:cars_project/modules/Login/Register.dart';
import 'package:cars_project/modules/Login/login.dart';
import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class BoardinaScreen extends StatelessWidget {
  const BoardinaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primeColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: [
                SizedBox(height: constraints.maxHeight / 2 - 84),
                Center(
                  child: Image.asset(
                    'assets/images/BoardinaLogo.jpg',
                    height: 168,
                    width: 164,
                    fit: BoxFit.cover,
                  ),
                ),
                Spacer(),
                loginButton(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        transitionDuration: Duration(milliseconds: 300),
                        transitionsBuilder: (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                            opacity: CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOut, // زي ease-out
                            ),
                            child: child,
                          );
                        },
                        pageBuilder: (context, animation, secondaryAnimation) => LoginScreen(),
                      ),
                    );
                  },
                  bgColor: ColorManager.primeColor,
                  radiusColor: Colors.transparent,
                  textButton: 'تسجيل الدخول',
                  textColor: Colors.white,
                ),
                SizedBox(height: 16),
                loginButton(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        transitionDuration: Duration(milliseconds: 300),
                        transitionsBuilder: (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                            opacity: CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOut, // زي ease-out
                            ),
                            child: child,
                          );
                        },
                        pageBuilder: (context, animation, secondaryAnimation) => RegisterScreen(),
                      ),
                    );
                  },
                  bgColor: Colors.white,
                  radiusColor: ColorManager.primeColor,
                  textButton: 'انضم إلينا',
                  textColor: ColorManager.primeColor,
                ),
                SizedBox(height: 16),
                googleLoginButton(
                  onTap: () {},
                  bgColor: Colors.white,
                  radiusColor: Color(0xFFE2E8F0),
                  textButton: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'دخول باستخدام جوجل',
                        style: StyleManager.primeStyle
                      ),
                      SizedBox(width: 10,),
                      SvgPicture.asset(
                          'assets/icons/google_icon.svg',
                        height: 24,
                        width: 24,
                      ),
                    ],
                  ),
                  widthBoarder: 2,
                ),
                SizedBox(height: 40),
              ],
            ),
          );
        },
      ),

    );
  }
}
