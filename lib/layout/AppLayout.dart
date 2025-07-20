import 'package:cars_project/shared/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';

import '../shared/cubit/cubit.dart';
import '../shared/cubit/states.dart';
// import 'app_cubit.dart'; // Import your cubit file
// import 'color_manager.dart'; // Import your color manager

class AppLayout extends StatelessWidget {
  const AppLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: cubit.screens[cubit.currentIndex],
            bottomNavigationBar: Stack(
              children: [
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: ColorManager.primeColor, // ColorManager.primeColor
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        spreadRadius: 0,
                        offset: const Offset(0, -2),
                      )
                    ],
                  ),
                ),
                BottomNavigationBar(
                  items: cubit.bottomItems,
                  currentIndex: cubit.currentIndex,
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  selectedItemColor: const Color(0xFFFFFFFF),
                  unselectedItemColor: const Color(0xFFC2C9D4),
                  selectedLabelStyle: const TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    color: Color(0xFFC2C9D4),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                  type: BottomNavigationBarType.fixed,
                  onTap: (index) {
                    cubit.changeNavBarIndex(index);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}