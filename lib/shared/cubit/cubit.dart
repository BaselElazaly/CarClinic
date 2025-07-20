import 'package:cars_project/shared/cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../modules/Home/home.dart';
import '../../modules/Order/order.dart';
import '../../modules/Services/servicesScreen.dart';
import '../../modules/Vehicles/vehicles.dart';

// Cubit
class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialStates());

  static AppCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    OrderScreen(),
    ServicesScreen(),
    VehiclesScreen(),
  ];

  // أيقونات غير مفعلة (unselected)
  final List<String> unselectedIcons = [
    'assets/icons/home.svg',
    'assets/icons/orders.svg',
    'assets/icons/services.svg',
    'assets/icons/vehicles.svg',
  ];

  // أيقونات مفعلة (selected)
  final List<String> selectedIcons = [
    'assets/icons/home_active.svg',
    'assets/icons/orders_active.svg',
    'assets/icons/services_active.svg',
    'assets/icons/vehicles_active.svg',
  ];

  final List<String> labels = [
    'الرئيسية',
    'طلباتي',
    'الخدمات',
    'مركباتي'
  ];

  void changeNavBarIndex(int index) {
    currentIndex = index;
    emit(AppBottomNavState());
  }

  List<BottomNavigationBarItem> get bottomItems {
    return List.generate(selectedIcons.length, (index) {
      final bool isSelected = currentIndex == index;

      return BottomNavigationBarItem(
        icon: Container(
          padding: const EdgeInsets.only(top: 8),
          child: SvgPicture.asset(
            isSelected ? selectedIcons[index] : unselectedIcons[index],
            width: 28,
            height: 28,
          ),
        ),
        label: labels[index],
      );
    });
  }
}