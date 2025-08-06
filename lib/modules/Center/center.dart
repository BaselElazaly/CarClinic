import 'package:buildcondition/buildcondition.dart';
import 'package:cars_project/layout/CenterAppLayout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../shared/components/components.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../Home/Spare_Parts.dart';
import 'centerDetailesModify.dart';
import 'centerOrders.dart';

class CenterScreen extends StatefulWidget {
  const CenterScreen({super.key});

  @override
  State<CenterScreen> createState() => _CenterScreenState();
}

class _CenterScreenState extends State<CenterScreen> {
  double rating = 3.5;
  int reviewCount = 100;
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    var cubit = AppCubit.get(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(
                            builder:
                                (context) => CenterDetailesModifyScreen(),
                          ),
                        );
                      },
                      child: SvgPicture.asset(
                          'assets/icons/edit.svg'
                      ),
                    ),
                    Expanded(child: Container()),
                    InkWell(
                      onTap: () {
                        cubit.changeNavBarCenterIndex(1); // غير التاب جوه CenterNavLayout
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => CenterAppLayout()),
                              (route) => false,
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
                  ],
                ),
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
                  padding: const EdgeInsets.all(5.0),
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
                    if (index < rating.floor()) {
                      return Icon(
                        Icons.star,
                        color: Colors.orange,
                        size: 16,
                      );
                    } else if (index < rating) {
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
                    '$rating  ',
                    style: StyleManager.primeStyle.copyWith(fontSize: 12),
                  ),
                  Text(
                    '(+$reviewCount)',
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
                      fieldBuilder(
                        iconLocation: 'assets/icons/kite.svg',
                        headerText: 'العنوان',
                        body: Text(
                          'فرع (مدينة نصر2) شارع النزهة أمام الرقابة الإدارية',
                          style: StyleManager.primeStyle.copyWith(
                            fontSize: 12,
                          ),
                        ),
                      ),
                      fieldBuilder(
                        iconLocation: 'assets/icons/phone.svg',
                        headerText: 'أرقام التواصل',
                        body:Text(
                          '01023456789 - 01123456789',
                          style: StyleManager.primeStyle.copyWith(
                            fontSize: 12,
                          ),
                        ),
                      ),
                      fieldBuilder(
                        iconLocation: 'assets/icons/tool.svg',
                        headerText: 'الخدمات المتاحة',
                        height: 10,
                        body:Column(
                          children: [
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
                            SizedBox(height: 20,),
                            loginButton(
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
                                    pageBuilder: (context, animation, secondaryAnimation) => SparePartsScreen(),
                                  ),
                                );
                              },
                              bgColor: ColorManager.primeColor,
                              radiusColor: ColorManager.primeColor,
                              textButton: 'قطع غيار',
                              textColor: Colors.white,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10,),
                      fieldBuilder(
                        iconLocation: 'assets/icons/certificate.svg',
                        headerText: 'الماركات',
                        height: 10,
                        body: SizedBox(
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
                      ),
                      SizedBox(height: 10,),
                      fieldBuilder(
                        iconLocation: 'assets/icons/Comment.svg',
                        headerText: 'أراء العملاء',
                        height: 10,
                        body: reviewCardBuilder(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
