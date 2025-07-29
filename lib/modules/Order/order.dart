import 'package:buildcondition/buildcondition.dart';
import 'package:cars_project/shared/cubit/states.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/components/components.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/styles/styles.dart';
import '../Home/home.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    var cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            key: scaffoldKey,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(height: 20,),
                      Row(children: [
                        Expanded(
                          child: Text(
                            'طلباتي',
                            style: StyleManager.primeStyle.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w700
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: (){
                            cubit.changeNavBarIndex(0);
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
                                pageBuilder: (context, animation, secondaryAnimation) => HomeScreen(),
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
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () => cubit.changeOrderTab(0),
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: cubit.currentOrderTabIndex == 0
                                    ? ColorManager.primeColor
                                    : Colors.transparent),
                                    boxShadow: [
                                      BoxShadow(
                                        offset: Offset(0, 0),
                                        blurRadius: 4,
                                        spreadRadius: 0,
                                        color: Colors.black12
                                      )
                                    ]
                                  ),
                                  child: Center(child:
                                  Text('قيد التنفيذ',
                                    style: StyleManager.primeStyle.copyWith(
                                        color: Color(0xFF475569),
                                        fontSize: 16
                                    ),
                                  )
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: InkWell(
                                onTap: () => cubit.changeOrderTab(1),
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: cubit.currentOrderTabIndex == 1
                                        ? ColorManager.primeColor
                                        : Colors.transparent),
                                    boxShadow: [
                                        BoxShadow(
                                      offset: Offset(0, 0),
                                    blurRadius: 4,
                                    spreadRadius: 0,
                                    color: Colors.black12
                                )
                                      ]
                                  ),
                                  child: Center(child:
                                  Text('السابق',
                                  style: StyleManager.primeStyle.copyWith(
                                    color: Color(0xFF475569),
                                    fontSize: 16
                                  ),
                                  )
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16),
                      cubit.currentOrderTabIndex == 0
                          ? processingOrderCardBuilder()
                          : lastOrderCardBuilder(),
                      SizedBox(height: 20,)
                    ],
                  ),
                ),
              ),
            ),
          );
        },
    );
  }


}