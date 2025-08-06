import 'package:cars_project/shared/components/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../../shared/styles/styles.dart';

class CenterOrdersDetailsNote extends StatefulWidget {
  const CenterOrdersDetailsNote({super.key});

  @override
  State<CenterOrdersDetailsNote> createState() =>
      _CenterOrdersDetailsNoteState();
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
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'تاريخ الصيانة',
                            style: StyleManager.primeStyle.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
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
                    SizedBox(height: 30),
                    Text(
                      'مراكز تمت زيارتها ',
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 10),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: BouncingScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      clipBehavior: Clip.none,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      itemBuilder:
                          (context, index) => maintenanceHistory(
                            name: 'الميكانيكي',
                            address: 'مدينة نصر - القاهرة',
                            service: 'خدمة السيارة - البطاريات',
                            carModel: 'شيفروليه',
                            date: '20  ديسمبر  2024',
                            time: '00 : 3 - 00 : 4 مساءً',
                            notes: 'البطارية تواجه مشكلة تفريغ الشحن بسرعة دون استخدام أي أجهزة كهربائية في السيارة، مما يؤدي إلى صعوبة في تشغيل المحرك بعد التوقف لفترات قصيرة. ',
                          ),
                      separatorBuilder:
                          (context, index) => SizedBox(height: 20),
                      itemCount: 1,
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
