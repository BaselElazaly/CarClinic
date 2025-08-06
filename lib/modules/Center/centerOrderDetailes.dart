import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/cubit/cubit.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/cubit/states.dart';
import 'centerOrdersDetails-Note.dart';

class CenterOrderDetailes extends StatefulWidget {
  const CenterOrderDetailes({
    super.key,
    required this.name,
    required this.phoneNumber,
    required this.address,
    required this.brand,
    required this.model,
    required this.carYear,
    required this.services,
    required this.servicesNumber,
    required this.date,
    required this.time,
    required this.detailes,
  });
  final String name;
  final String phoneNumber;
  final String address;
  final String brand;
  final String model;
  final String carYear;
  final String date;
  final String time;
  final String detailes;
  final List<String> services;
  final int servicesNumber;

  @override
  State<CenterOrderDetailes> createState() => _CenterOrderDetailesState();
}

class _CenterOrderDetailesState extends State<CenterOrderDetailes> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  late FixedExtentScrollController hourController;
  late FixedExtentScrollController minuteController;
  late FixedExtentScrollController periodController;

  List<String> firstFormFieldNames = [
    'رقم التواصل',
    'العنوان',
    'نوع السيارة',
    'الموديل',
    'السنة',
  ];
  List<String> thirdFormFieldNames = ['التاريخ', 'الوقت'];
  List<TextEditingController> firstControllers = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  List<TextEditingController> thirdControllers = [
    TextEditingController(),
    TextEditingController(),
  ];
  late List<TextEditingController> secondControllers;

  @override
  void initState() {
    super.initState();
    List<String> firstFormFieldTexts = [
      widget.phoneNumber,
      widget.address,
      widget.brand,
      widget.model,
      widget.carYear,
    ];
    List<String> thirdFormFieldTexts = [widget.date, widget.time];
    List<String> services = widget.services;
    for (int i = 0; i < 5; i++) {
      firstControllers[i].text = firstFormFieldTexts[i];
    }
    for (int i = 0; i < 2; i++) {
      thirdControllers[i].text = thirdFormFieldTexts[i];
    }
    secondControllers = List.generate(
      widget.servicesNumber,
      (index) => TextEditingController(
        text: index < widget.services.length ? widget.services[index] : '',
      ),
    );
  }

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
                        Expanded(child: Container()),
                        InkWell(
                          onTap: () {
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
                      'Jenny Wilson',
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 10),
                    ListView.separated(
                      clipBehavior: Clip.none,
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      physics: BouncingScrollPhysics(),
                      itemBuilder:
                          (context, index) => defaultFormField(
                            context: context,
                            textAlign: TextAlign.center,
                            controller: firstControllers[index],
                            hintText: '',
                            fontFamily: 'GE',
                            headText: firstFormFieldNames[index],
                            validator: null,
                            isClickable: false,
                            readOnly: true,
                          ),
                      separatorBuilder:
                          (context, index) => SizedBox(height: 10),
                      itemCount: 5,
                    ),
                    SizedBox(height: 10),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        children: [
                          Text('الخدمة', style: StyleManager.primeStyle),
                        ],
                      ),
                    ),
                    SizedBox(height: 5),
                    ListView.separated(
                      clipBehavior: Clip.none,
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      physics: BouncingScrollPhysics(),
                      itemBuilder:
                          (context, index) => defaultFormField(
                            context: context,
                            textAlign: TextAlign.center,
                            controller: secondControllers[index],
                            hintText: '',
                            fontFamily: 'GE',
                            isHeadText: false,
                            headText: '',
                            validator: null,
                            isClickable: false,
                            readOnly: true,
                          ),
                      separatorBuilder: (context, index) => SizedBox(height: 8),
                      itemCount: widget.servicesNumber,
                    ),
                    SizedBox(height: 10),
                    ListView.separated(
                      clipBehavior: Clip.none,
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      scrollDirection: Axis.vertical,
                      physics: BouncingScrollPhysics(),
                      itemBuilder:
                          (context, index) => defaultFormField(
                            context: context,
                            textAlign: TextAlign.center,
                            controller: thirdControllers[index],
                            hintText: '',
                            fontFamily: 'GE',
                            textDirection: TextDirection.rtl,
                            headText: thirdFormFieldNames[index],
                            validator: null,
                            isClickable: false,
                            readOnly: true,
                          ),
                      separatorBuilder:
                          (context, index) => SizedBox(height: 10),
                      itemCount: 2,
                    ),
                    SizedBox(height: 10),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        children: [
                          Text('تفاصيل', style: StyleManager.primeStyle),
                        ],
                      ),
                    ),
                    SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Container(
                        padding: EdgeInsets.all(12),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 0),
                              blurRadius: 4,
                              color: Colors.black12,
                            ),
                          ],
                          color: Colors.white,
                        ),
                        child: Text(
                          widget.detailes,
                          style: StyleManager.primeStyle.copyWith(
                            fontSize: 12,
                            height: 1.8,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        SvgPicture.asset('assets/icons/paperClip.svg'),
                        SizedBox(width: 5),
                        InkWell(
                          onTap: (){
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
                                pageBuilder: (context, animation, secondaryAnimation) => CenterOrdersDetailsNote()
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.only(bottom: 0.1),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Color(0xFF475569),
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Text(
                              'تاريخ الصيانة',
                              style: TextStyle(
                                height: 1.05,
                                fontSize: 20,
                                color: Color(0xFF475569),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Column(
                        children: [
                          Container(
                            child: loginButton(
                              onTap: (){
                                Navigator.pop(context);
                              },
                              bgColor: ColorManager.primeColor,
                              radiusColor: ColorManager.primeColor,
                              textButton: 'قبول',
                              textColor: Colors.white,
                            ),
                          ),
                          SizedBox(height: 10,),
                          Container(
                            child: loginButton(
                              onTap: (){
                                showDateTimeDialog(context);
                              },
                              bgColor: Colors.white,
                              radiusColor: ColorManager.secColor,
                              textButton: 'طلب تأجيل',
                              textColor: Color(0xFF475569),
                            ),
                          ),
                          SizedBox(height: 10,),
                          Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0, 0),
                                  color: Colors.black12,
                                  blurRadius: 4
                                )
                              ]
                            ),
                            child: loginButton(
                              onTap: (){
                                showSimpleDialog(
                                    context,
                                    'هل أنت متأكد من الإعتذار عن الخدمة ؟',
                                    (){Navigator.pop(context);}
                                );
                              },
                              bgColor: Colors.white,
                              radiusColor: Colors.transparent,
                              textButton: 'اعتذار',
                              textColor: Color(0xFF475569),
                            ),
                          ),
                          SizedBox(height: 30,),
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
