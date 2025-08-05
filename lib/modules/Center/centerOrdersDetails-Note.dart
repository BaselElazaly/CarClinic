import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../../shared/styles/styles.dart';

class CenterOrdersDetailsNote extends StatefulWidget {
  const CenterOrdersDetailsNote({super.key});

  @override
  State<CenterOrdersDetailsNote> createState() => _CenterOrdersDetailsNoteState();
}

class _CenterOrdersDetailsNoteState extends State<CenterOrdersDetailsNote> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    AppCubit cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          key: scaffoldKey,
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Row(children: [
                      Expanded(
                        child: Text(
                          'تاريخ الصيانة',
                          style: StyleManager.primeStyle.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w700
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: (){
                          cubit.changeNavBarIndex(0);
                          Navigator.pop(context);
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
                    SizedBox(height: 30),
                    Text(
                      'مراكز تمت زيارتها ',
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 10,),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                              offset: Offset(0, 0),
                              blurRadius: 4,
                              color: Colors.black12
                          )
                        ],
                        color: Colors.white,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 15,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'الميكانيكي',
                              style: StyleManager.primeStyle.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'مدينة نصر - القاهرة',
                              style: StyleManager.primeStyle.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          SizedBox(height: 10,),
                          Container(
                            width: double.infinity,
                            height: 1,
                            color: Color(0xFFE3E3E3),
                          ),
                          SizedBox(height: 10,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'خدمة السيارة - البطاريات',
                              style: StyleManager.primeStyle.copyWith(
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(height: 5,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'شيفروليه',
                              style: StyleManager.primeStyle.copyWith(
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'التاريخ :  20  ديسمبر  2024',
                              style: StyleManager.primeStyle.copyWith(
                                fontSize: 12,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'الوقت :  00 : 3 - 00 : 4 مساءً',
                              style: StyleManager.primeStyle.copyWith(
                                fontSize: 12,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(height: 20,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'ملاحظات',
                              style: StyleManager.primeStyle.copyWith(
                                  color: Color(0xFF475569)
                              ),
                            ),
                          ),
                          SizedBox(height: 5,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Container(
                              padding: EdgeInsets.all(16),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                      offset: Offset(0, 0),
                                      blurRadius: 4,
                                      color: Colors.black12
                                  )
                                ],
                                color: Colors.white,
                              ),
                              child: Text(
                                'البطارية تواجه مشكلة تفريغ الشحن بسرعة دون استخدام أي أجهزة كهربائية في السيارة، مما يؤدي إلى صعوبة في تشغيل المحرك بعد التوقف لفترات قصيرة. ',
                                style: StyleManager.primeStyle.copyWith(
                                  fontSize: 12,
                                  height: 1.8,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 15,),
                        ],
                      ),
                    ),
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
