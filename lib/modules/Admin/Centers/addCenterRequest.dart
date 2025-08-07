import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../shared/cubit/cubit.dart';
import '../../../shared/styles/styles.dart';
import '../../Login/login.dart';

class AddCenterRequest extends StatefulWidget {
  const AddCenterRequest({super.key});

  @override
  State<AddCenterRequest> createState() => _AddCenterRequestState();
}

class _AddCenterRequestState extends State<AddCenterRequest> {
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
                        cubit.toggleCenterNotificationScreen(false);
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
                        cubit.isCenterNotificationOn = false;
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
            ],
          ),
        )
    );
  }
}
