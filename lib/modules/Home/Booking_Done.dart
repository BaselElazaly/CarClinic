import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/cubit/cubit.dart';
import 'package:cars_project/shared/cubit/states.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../layout/AppLayout.dart';
import '../../shared/styles/styles.dart';

class BookingDoneScreen extends StatefulWidget {
  const BookingDoneScreen({super.key});

  @override
  State<BookingDoneScreen> createState() => _BookingDoneScreenState();
}

class _BookingDoneScreenState extends State<BookingDoneScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: Container()),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundColor: Color(0xFFF1F5F9),
                            ),
                            Icon(
                              Icons.arrow_forward,
                              size: 20,
                              color: Color(0xFF475569),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight / 4.5),
                  SvgPicture.asset(
                    'assets/icons/bookingDone.svg',
                    height: screenHeight * 0.2,
                    width: screenWidth * 0.2,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(height: 30),
                  Text(
                    'تم تسجيل الطلب بنجاح!',
                    style: StyleManager.primeStyle.copyWith(
                      color: Color(0xFF475569),
                    ),
                  ),
                  SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'لقد تلقينا طلبك والمركز يعمل على مراجعته في أقرب وقت ممكن',
                      textAlign: TextAlign.center,
                      style: StyleManager.primeStyle.copyWith(
                        color: Color(0xFF747474),
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Expanded(child: Container()),
                  loginButton(
                    onTap: (){
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => AppLayout()),
                            (route) => false,
                      );
                    },
                    bgColor: ColorManager.primeColor,
                    radiusColor: ColorManager.primeColor,
                    textButton: 'الذهاب الى الرئيسية',
                    textColor: Colors.white,
                  ),
                  SizedBox(height: 20,)
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
