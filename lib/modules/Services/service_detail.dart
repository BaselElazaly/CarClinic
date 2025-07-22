import 'dart:developer';

import 'package:cars_project/modules/Home/home.dart';
import 'package:cars_project/modules/Services/servicesScreen.dart';
import 'package:cars_project/shared/cubit/states.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/components/components.dart';
import '../../shared/cubit/cubit.dart';

class ServiceDetailScreen extends StatelessWidget {
  final String serviceName;

  const ServiceDetailScreen({
    Key? key,
    required this.serviceName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 20,),
                    Row(children: [
                      Expanded(
                        child: Text(
                          'الخدمات',
                          style: StyleManager.primeStyle.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w700
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: (){
                          cubit.changeNavBarIndex(1);
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              transitionDuration: Duration(milliseconds: 300),
                              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                return FadeTransition(
                                  opacity: CurvedAnimation(
                                    parent: animation,
                                    curve: Curves.easeOut,
                                  ),
                                  child: child,
                                );
                              },
                              pageBuilder: (context, animation, secondaryAnimation) => ServicesScreen(),
                            ),
                          );
                        },
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundColor: Color(0xFFF1F5F9),
                            ),
                            Icon(Icons.arrow_forward, size: 20, color: Color(0xFF475569),)
                          ],
                        ),
                      ),
                    ],),
                    SizedBox(height: 30,),
                    Text(
                      serviceName,
                      style: StyleManager.primeStyle.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w700
                      ),
                    ),
                    SizedBox(height: 10,),
                    serviceCenterBuilder()
                  ],
                ),
              ),
            ),
          );
    },
    );
  }
}