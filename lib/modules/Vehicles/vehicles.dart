import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/components/components.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../../shared/styles/styles.dart';
import '../Home/home.dart';
import '../Services/servicesScreen.dart';

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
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
                          'مركباتي',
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
                    Container(
                      width: double.infinity,
                      height: screenHeight*0.28,
                      padding: EdgeInsets.only(top: 20, bottom: 20,),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4,
                            offset: Offset(0, 0),
                            color: Colors.black12
                          )
                        ]
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(right: 20),
                                        child: Text(
                                            'Suzuki',
                                          style: StyleManager.primeStyle.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(right: 20),
                                        child: Text(
                                            'Suzuki Baleno',
                                          style: StyleManager.primeStyle,
                                        ),
                                      ),
                                      SizedBox(height: 5,),
                                      Container(
                                        width: double.infinity,
                                        height: 1,
                                        color: Color(0xFFE3E3E3),
                                      ),
                                      SizedBox(height: 5,),
                                      Padding(
                                        padding: const EdgeInsets.only(right: 20),
                                        child: Text(
                                          'ق ن و 1234',
                                          style: StyleManager.primeStyle.copyWith(
                                              color: Color(0xFF475569)
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 5,),
                                      Padding(
                                        padding: const EdgeInsets.only(right: 20),
                                        child: Text(
                                          'VF1ABCD1234567890',
                                          style: StyleManager.primeStyle.copyWith(
                                            fontSize: 12,
                                            fontFamily: 'Montserrat',
                                            color: Color(0xFF475569)
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                              ),
                              SizedBox(width: 10,),
                              Expanded(
                                child: Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Image.asset(
                                    'assets/images/car.png',
                                    matchTextDirection: true,
                                  ),
                                )

                              ),
                            ],
                          ),
                          Expanded(child: Container()),
                          Padding(
                            padding: const EdgeInsets.only(left: 20, right: 20),
                            child: Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: (){
                                      AppCubit.get(context).changeNavBarIndex(1);
                                      AppCubit.get(context).navigatorKey.currentState?.push(
                                        MaterialPageRoute(
                                          builder:
                                              (context) =>
                                              ServicesScreen(),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      height: 40,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(8),
                                          boxShadow: [
                                            BoxShadow(
                                                blurRadius: 4,
                                                offset: Offset(0, 0),
                                                color: Colors.black12
                                            )
                                          ]
                                      ),
                                      child: Center(
                                        child: Text(
                                          'حجز خدمة',
                                          style: StyleManager.primeStyle.copyWith(
                                            fontSize: 12,
                                            color: Color(0xFF475569)
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10,),
                                Expanded(
                                  child: InkWell(
                                    onTap: (){
                                      showDeletingDialog(context);
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      height: 40,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(
                                            color: Color(0xFFD12E34)
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                                blurRadius: 4,
                                                offset: Offset(0, 0),
                                                color: Colors.black12
                                            )
                                          ]
                                      ),
                                      child: Center(
                                        child: Text(
                                          'حذف',
                                          style: StyleManager.primeStyle.copyWith(
                                            fontSize: 12,
                                            color: Color(0xFFD12E34)
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    )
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
