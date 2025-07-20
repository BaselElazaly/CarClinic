import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section
                  Row(
                    children: [
                      // User Icon
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'مرحباً، ....',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF475569),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Text(
                                  'المنصورة، الدقهلية',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                SvgPicture.asset(
                                  'assets/icons/arrow_down.svg', // أيقونة السهم
                                  width: 16,
                                  height: 16,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      SvgPicture.asset(
                        'assets/icons/user.svg',
                        width: 40,
                        height: 40,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Search Section
                  Row(
                    children: [
                      Container(
                        width: 287,
                        height: 44,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFFFF),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFF64748B),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            // Search Field
                            Expanded(
                              child: TextField(
                                textAlign: TextAlign.right,
                                style: StyleManager.primeStyle.copyWith(
                                  color: Color(0xFF475569),
                                  fontFamily: 'Cairo',
                                ),
                                cursorColor: ColorManager.primeColor,
                                decoration: InputDecoration(
                                  hintText: 'بحث',
                                  hintStyle: const TextStyle(
                                    color: Color(0xFF475569),
                                    fontSize: 16,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.zero,
                                  suffixIcon: Padding(
                                    padding: const EdgeInsets.only(right: 14.0),
                                    child: SvgPicture.asset(
                                      'assets/icons/search.svg',
                                      width: 20,
                                      height: 20,
                                    ),
                                  ),
                                  suffixIconConstraints: const BoxConstraints(
                                    minWidth: 20,
                                    minHeight: 20,
                                  ),
                                  isDense: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () {},
                        child: SvgPicture.asset(
                          'assets/icons/filter.svg',
                          width: 28,
                          height: 28,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Text(
                    'أفضل المراكز',
                    style: StyleManager.primeStyle.copyWith(
                      color: Color(0xFF475569),
                    ),
                  ),
                  SizedBox(height: 10),
                  serviceCenterBuilder(),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'الخدمات المقترحة',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF475569),
                            fontWeight: FontWeight.w500
                          ),
                        ),
                      ),
                      Container(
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
                          'المزيد',
                          style: TextStyle(
                            height: 1.05,
                            fontSize: 16,
                            color: Color(0xFF475569),
                            fontWeight: FontWeight.w500
                          ),
                        ),
                      ),

                    ],
                  ),
                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: serviceCardBuilder(context)
                    ),
                  ),
                  SizedBox(height: 10,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
