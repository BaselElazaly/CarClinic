import 'package:cars_project/modules/Admin/Settings/settings.dart';
import 'package:cars_project/modules/Login/login.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../shared/components/components.dart';
import '../../../shared/cubit/cubit.dart';
import 'addRequest.dart';

class AddRequest extends StatefulWidget {
  const AddRequest({super.key});

  @override
  State<AddRequest> createState() => _AddRequestState();
}

class _AddRequestState extends State<AddRequest> {
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    var cubit = AppCubit.get(context);
    return SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'إعدادات الموقع',
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Expanded(child: Container()),
                    InkWell(
                      onTap: () {
                        cubit.toggleNotificationScreen(false);
                      },
                      child: SvgPicture.asset(
                        'assets/icons/notficationOn.svg',
                        height: 32,
                        width: 32,
                      ),
                    ),
                    SizedBox(width: 15,),
                    InkWell(
                      onTap: () {
                        cubit.isNotificationOn = false;
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => LoginScreen()),
                              (route) => false,
                        );
                      },
                      child: SvgPicture.asset(
                        'assets/icons/signOut.svg',
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Text(
                'طلب إضافة',
                style: StyleManager.primeStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w700
                ),
              ),
              SizedBox(height: 30),
              addRequestCardBuilder(),
            ],
          ),
        )
    );
  }
}
