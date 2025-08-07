import 'package:cars_project/shared/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';

import '../modules/Admin/Centers/addCenterRequest.dart';
import '../modules/Admin/Centers/centers.dart';
import '../modules/Admin/Settings/addRequest.dart';
import '../modules/Admin/Settings/settings.dart';
import '../modules/Center/center.dart';
import '../shared/cubit/cubit.dart';
import '../shared/cubit/states.dart';
// import 'app_cubit.dart'; // Import your cubit file
// import 'color_manager.dart'; // Import your color manager

class AdminAppLayout extends StatelessWidget {
  const AdminAppLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Directionality(
          textDirection: TextDirection.rtl,
          child: PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (cubit.currentAdminIndex != 0) {
                cubit.changeNavBarIndex(0);
              } else {
                SystemNavigator.pop();
              }
            },
            child: Scaffold(
              body: Builder(
                builder: (context) {
                  if (cubit.currentAdminIndex == 2) {
                    return cubit.isNotificationOn ? AddRequest() : SettingsScreen();
                  } else if (cubit.currentAdminIndex == 0) {
                    return cubit.isCenterNotificationOn ? AddCenterRequest() : CentersScreen();
                  } else {
                    return cubit.adminScreens[cubit.currentAdminIndex];
                  }
                },
              ),
              bottomNavigationBar: Container(
                height: 80,
                decoration: BoxDecoration(
                  color: ColorManager.primeColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: BottomNavigationBar(
                  items: cubit.adminBottomItems,
                  currentIndex: cubit.currentAdminIndex,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  selectedItemColor: const Color(0xFFFFFFFF),
                  unselectedItemColor: const Color(0xFFC2C9D4),
                  selectedLabelStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                  type: BottomNavigationBarType.fixed,
                  onTap: (index) {
                    cubit.isNotificationOn = false;
                    cubit.isCenterNotificationOn = false;
                    cubit.changeNavBarAdminIndex(index);
                  },
                ),
              ),
            ),
          ),
        );

      },
    );
  }
}
