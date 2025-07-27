import 'package:cars_project/modules/Home/Center_detailes.dart';
import 'package:cars_project/modules/Home/Payment.dart';
import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart' as intl;
import 'dart:ui';

import '../../shared/cubit/cubit.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({
    super.key,
    required this.name,
    required this.address,
    required this.imagePath,
  });
  final String name;
  final String address;
  final String imagePath;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var notesController = TextEditingController();
  bool isCarServiceSelected = false;
  bool isOtherServiceSelected = false;
  bool isThirdServiceSelected = false;
  List<String> services = [
    'خدمة السيارات',
    'خدمة التوصيل',
    'خدمة الصيانة',
    'خدمة الغسيل',
    'خدمة التنظيف',
  ];
  Set<String> selectedServices = {};
  int selectedIndex = 0;
  int? calendarSelectedIndex; // لو مش null يبقى المربع الرابع هو اللي متعلم عليه
  DateTime? selectedCalendarDate; // التاريخ اللي اختاره اليوزر

  List<DateTime> dates = [
    DateTime.now(),
    DateTime.now().add(Duration(days: 1)),
    DateTime.now().add(Duration(days: 2)),
  ];

  List<String> labels = ['اليوم', 'غدًا', 'بعد غد']; // التالتة هنحسبها دايناميك

  void _openCalendar() async {
    DateTime? selected = await showDatePicker(
      context: context,
      initialDate: dates[selectedIndex],
      firstDate: DateTime.now(), // بداية من النهاردة فقط
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: ColorManager.primeColor,      // لون رأس النتيجة (العنوان و OK/Cancel)
              onPrimary: Colors.white,             // لون النص على الزر الأساسي
              onSurface: ColorManager.primeColor,           // لون النص داخل الواجهة
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: ColorManager.primeColor, // لون زر "إلغاء" مثلاً
              ),
            ), dialogTheme: DialogThemeData(backgroundColor: Colors.white), // خلفية نافذة النتيجة
          ),
          child: child!,
        );
      },
    );

    if (selected != null) {
      setState(() {
        calendarSelectedIndex = 3; // نعلم على المربع الرابع
        selectedCalendarDate = selected; // نحفظ التاريخ المختار
        selectedIndex = -1;
      });
      print("Selected date: $selected");
    }
  }
  DateTime get selectedDate {
    if (calendarSelectedIndex == 3 && selectedCalendarDate != null) {
      return selectedCalendarDate!;
    } else {
      return dates[selectedIndex];
    }
  }

  final List<String> allTimeSlots = [
    '9:00 - 10:00 صباحًا',
    '10:00 - 11:00 صباحًا',
    '11:00 - 12:00 صباحًا',
    '12:00 - 1:00 مساءً',
    '1:00 - 2:00 مساءً',
    '2:00 - 3:00 مساءً',
    '3:00 - 4:00 مساءً',
    '4:00 - 5:00 مساءً',
  ];

  final List<String> availableSlots = [
    '9:00 - 10:00 صباحًا',
    '11:00 - 12:00 صباحًا',
    '12:00 - 1:00 مساءً',
    '2:00 - 3:00 مساءً',
    '3:00 - 4:00 مساءً',
  ];

  String? selectedSlot;



  @override
  Widget build(BuildContext context) {
    labels[2] = intl.DateFormat.EEEE('ar').format(dates[2]); // اسم اليوم بعد بكرة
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
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'الحجز',
                            style: StyleManager.primeStyle.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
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
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        children: [
                          Container(
                            height: screenHeight * 0.12,
                            width: screenHeight * 0.12,
                            decoration: BoxDecoration(
                              color: ColorManager.secColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  widget.imagePath,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                          Expanded(child: Container()),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                widget.name,
                                style: StyleManager.primeStyle.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                widget.address,
                                textAlign: TextAlign.right,
                                style: StyleManager.primeStyle.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        children: [Text('الخدمات المتاحة', style: StyleManager.primeStyle)],
                      ),
                    ),
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: services.length,
                        itemBuilder: (context, index) {
                          String service = services[index];
                          return serviceButton(
                            title: service,
                            isSelected: selectedServices.contains(service),
                            onTap: () {
                              setState(() {
                                if (selectedServices.contains(service)) {
                                  selectedServices.remove(service);
                                } else {
                                  selectedServices.add(service);
                                }
                              });
                            },
                          );
                        },
                        separatorBuilder: (context, index) => SizedBox(height: 8),
                      ),
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: defaultDropdownField(
                        context: context,
                        selectedValue: '',
                        hintText: '     السيارة',
                        hintTextColor: Color(0xFF94A3B8),
                        items: [],
                        headText: 'حدد السيارة',
                        validator:
                            (value) =>
                        value == null
                            ? 'برجاء اختيار السيارة'
                            : null,
                        onChanged: (value){},
                        isHeadText: true,
                      ),
                    ),
                    SizedBox(height: 20,),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        children: [Text('متى تريد الخدمة؟', style: StyleManager.primeStyle)],
                      ),
                    ),
                    SizedBox(height: 10,),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        children: [Text('حدد التاريخ', style: StyleManager.primeStyle)],
                      ),
                    ),
                    SizedBox(height: 5,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(4, (index) {
                        if (index == 3) {
                          bool isSelected = calendarSelectedIndex == 3;

                          return GestureDetector(
                            onTap: _openCalendar,
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: isSelected ? ColorManager.secColor : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(color: Colors.black12, blurRadius: 4),
                                ],
                                border: Border.all(
                                  color: isSelected ? Color(0xFF475569) : Colors.transparent,
                                  width: 1,
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  'assets/icons/calender.svg',
                                  width: 34,
                                  height: 34,
                                ),
                              ),
                            ),
                          );
                        }
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                              calendarSelectedIndex = null;
                            });
                          },
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: selectedIndex == index ? ColorManager.secColor : Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: selectedIndex == index ? Color(0xFF475569) : Colors.transparent,
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 4),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  labels[index],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF475569),
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  intl.DateFormat('d').format(dates[index]),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 20,),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        children: [Text('حدد وقت الزيارة', style: StyleManager.primeStyle)],
                      ),
                    ),
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: GridView.count(
                        crossAxisCount: 2, // 3 مربعات في كل صف
                        shrinkWrap: true,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        childAspectRatio: 2.5, // يتحكم في شكل المربع (جرب تعدله حسب التصميم)
                        physics: NeverScrollableScrollPhysics(), // عشان ميعملش Scroll
                        children: allTimeSlots.map((slot) {
                          final isAvailable = availableSlots.contains(slot);
                          final isSelected = selectedSlot == slot;

                          return GestureDetector(
                            onTap: isAvailable
                                ? () {
                              setState(() {
                                selectedSlot = slot;
                              });
                            }
                                : null,
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? ColorManager.secColor
                                    : isAvailable
                                    ? Colors.white
                                    : Colors.white,
                                border: Border.all(
                                  color: isSelected ? Color(0xFF475569) : Colors.transparent,
                                ),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 4,
                                    spreadRadius: 0,
                                    color: Colors.black12,
                                  )
                                ]
                              ),
                              child: Text(
                                slot,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: isAvailable ? Color(0xFF475569) : ColorManager.secColor,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        children: [Text('تفاصيل', style: StyleManager.primeStyle)],
                      ),
                    ),
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                        height: 123, // ارتفاع ثابت
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.transparent),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 4,
                              spreadRadius: 0,
                              color: Colors.black12,
                              offset: Offset(0, 0),
                            )
                          ]
                        ),
                        child: Scrollbar( // عشان يظهر سكرول واضح
                          child: SingleChildScrollView(
                            child: TextFormField(
                              controller: notesController, // لو عايز تمسك القيمة
                              maxLines: null, // يخلي الكتابة تستمر على قد ما تكتب
                              keyboardType: TextInputType.multiline,
                              style: StyleManager.primeStyle.copyWith(
                                fontSize: 12,
                              ),
                              decoration: InputDecoration(
                                hintText: 'ماهي مشكلتك ؟',
                                hintStyle: StyleManager.primeStyle.copyWith(
                                  fontSize: 12,
                                  color: ColorManager.secColor
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    loginButton(
                        onTap: (){
                          print('Selected services is: $selectedServices');
                          print('Selected date is: ${intl.DateFormat('yyyy-MM-dd').format(selectedDate)}');
                          print('Seleted time is: $selectedSlot');
                          print('Detailes content is: ${notesController.text}');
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
                              pageBuilder: (context, animation, secondaryAnimation) => PaymentScreen(),
                            ),
                          );
                          },
                        bgColor: ColorManager.primeColor,
                        radiusColor: ColorManager.primeColor,
                        textButton: 'متابعة',
                        textColor: Colors.white
                    ),
                    SizedBox(height: 20,),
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
