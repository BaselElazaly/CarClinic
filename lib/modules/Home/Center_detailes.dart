import 'package:buildcondition/buildcondition.dart';
import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/cubit/states.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/cubit/cubit.dart';
import 'home.dart';

class CenterDetailesScreen extends StatefulWidget {
  const CenterDetailesScreen({
    super.key,
    required this.name,
    required this.address,
    required this.rating,
    required this.reviewCount,
    required this.imagePath,
  });
  final String name;
  final String address;
  final double rating;
  final int reviewCount;
  final String imagePath;

  @override
  State<CenterDetailesScreen> createState() => _CenterDetailesScreenState();
}

class _CenterDetailesScreenState extends State<CenterDetailesScreen> {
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
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: InkWell(
                          onTap: () {
                            cubit.changeNavBarIndex(0);
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                transitionDuration: Duration(milliseconds: 300),
                                transitionsBuilder: (
                                  context,
                                  animation,
                                  secondaryAnimation,
                                  child,
                                ) {
                                  return FadeTransition(
                                    opacity: CurvedAnimation(
                                      parent: animation,
                                      curve: Curves.easeOut,
                                    ),
                                    child: child,
                                  );
                                },
                                pageBuilder:
                                    (context, animation, secondaryAnimation) =>
                                        HomeScreen(),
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
                              Icon(
                                Icons.arrow_forward,
                                size: 20,
                                color: Color(0xFF475569),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: screenHeight * 0.2,
                    width: screenHeight * 0.2,
                    decoration: BoxDecoration(
                      color: ColorManager.secColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/testServices.png',
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'الميكانيكي',
                    style: StyleManager.primeStyle.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    'مدينة نصر - القاهرة',
                    style: StyleManager.primeStyle.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ...List.generate(5, (index) {
                        if (index < widget.rating.floor()) {
                          return Icon(
                            Icons.star,
                            color: Colors.orange,
                            size: 16,
                          );
                        } else if (index < widget.rating) {
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(Icons.star, color: Colors.white, size: 12),
                              Icon(
                                Icons.star_half,
                                color: Colors.orange,
                                size: 16,
                              ),
                            ],
                          );
                        } else {
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(Icons.star, color: Colors.white, size: 12),
                              Icon(
                                Icons.star_border,
                                color: Colors.orange,
                                size: 16,
                              ),
                            ],
                          );
                        }
                      }),
                      SizedBox(width: 5),
                      Text(
                        '${widget.rating}  ',
                        style: StyleManager.primeStyle.copyWith(fontSize: 12),
                      ),
                      Text(
                        '(+${widget.reviewCount})',
                        style: StyleManager.primeStyle.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: ColorManager.secColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 3,
                          offset: const Offset(0, -1),
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.09),
                          spreadRadius: 0,
                          blurRadius: 5,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20),
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/kite.svg',
                                width: 20,
                                height: 20,
                              ),
                              Text(
                                ' العنوان',
                                style: StyleManager.primeStyle.copyWith(
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'فرع (مدينة نصر2) شارع النزهة أمام الرقابة الإدارية',
                            style: StyleManager.primeStyle.copyWith(
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/phone.svg',
                                width: 20,
                                height: 20,
                              ),
                              Text(
                                ' أرقام التواصل',
                                style: StyleManager.primeStyle.copyWith(
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '01023456789 - 01123456789',
                            style: StyleManager.primeStyle.copyWith(
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/tool.svg',
                                width: 20,
                                height: 20,
                              ),
                              Text(
                                ' الخدمات المتاحة',
                                style: StyleManager.primeStyle.copyWith(
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          BuildCondition(
                            condition: true,
                            builder:
                                (context) => ListView.separated(
                                  clipBehavior: Clip.none,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  physics: BouncingScrollPhysics(),
                                  itemCount: 5,
                                  itemBuilder:
                                      (context, index) => loginButton(
                                        onTap: () {},
                                        bgColor: Colors.white,
                                        radiusColor: Colors.white,
                                        textButton: 'خدمة المكيفات',
                                        textColor: Color(0xFF475569),
                                      ),
                                  separatorBuilder:
                                      (context, index) => SizedBox(height: 10),
                                ),
                            fallback:
                                (context) => Center(
                                  child: CircularProgressIndicator(
                                    color: ColorManager.primeColor,
                                  ),
                                ),
                          ),
                          SizedBox(height: 30),
                          loginButton(
                            onTap: (){},
                            bgColor: ColorManager.primeColor,
                            radiusColor: ColorManager.primeColor,
                            textButton: 'قطع غيار',
                            textColor: Colors.white,
                          ),
                          SizedBox(height: 30,),
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/certificate.svg',
                                width: 20,
                                height: 20,
                              ),
                              Text(
                                ' الماركات',
                                style: StyleManager.primeStyle.copyWith(
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          SizedBox(
                            height: 70,
                            child: BuildCondition(
                              condition: true,
                              builder:
                                  (context) => ListView.separated(
                                clipBehavior: Clip.none,
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                physics: BouncingScrollPhysics(),
                                itemCount: 4,
                                itemBuilder:
                                    (context, index) => Container(
                                      width: 70,
                                      height: 70,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8)
                                      ),
                                      child: ClipRRect(
                                        child: Image.asset(
                                          'assets/images/Kia.png',
                                          height: 60,
                                          width: 60,
                                          fit: BoxFit.fill,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                separatorBuilder:
                                    (context, index) => SizedBox(width: 10),
                              ),
                              fallback:
                                  (context) => Center(
                                child: CircularProgressIndicator(
                                  color: ColorManager.primeColor,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20,),
                          
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 159,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: ColorManager.secColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 2,
                          offset: const Offset(0, -1),
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.09),
                          spreadRadius: 0,
                          blurRadius: 4,
                          offset: const Offset(0, -4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 25,
                      ),
                      child: Center(
                        child: Column(
                          children: [
                            loginButton(
                              onTap: () {},
                              bgColor: ColorManager.primeColor,
                              radiusColor: ColorManager.primeColor,
                              textButton: 'حجز',
                              textColor: Colors.white,
                            ),
                            SizedBox(height: 10),
                            loginButton(
                              onTap: () {},
                              bgColor: Colors.white,
                              radiusColor: Colors.white,
                              textButton: 'اتصال',
                              textColor: Color(0xFF475569),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
