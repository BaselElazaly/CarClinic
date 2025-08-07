import 'package:buildcondition/buildcondition.dart';
import 'package:cars_project/layout/CenterAppLayout.dart';
import 'package:cars_project/modules/onBoardina/boardina_screen.dart';
import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/cubit/states.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_portal/flutter_portal.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/cubit/cubit.dart';
import '../../Login/login.dart';
import '../../Services/servicesScreen.dart';


class CentersScreen extends StatefulWidget {
  const CentersScreen({super.key});

  @override
  State<CentersScreen> createState() => _CentersScreenState();
}

class _CentersScreenState extends State<CentersScreen> with RouteAware{
  bool isAnnounceEvaluation = false;
  bool isCalculateByLocation = false;
  late AppCubit cubit;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  List<bool> switchStates = [false, false, false];
  //bool isMenuOpen = false;



  @override
  void initState() {
    super.initState();
    cubit = AppCubit.get(context);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    cubit.changeBottomSheetState(isShow: false);
  }

  @override
  void dispose() {
    cubit.changeBottomSheetState(isShow: false);
    cubit.selectedDistrict = '';
    cubit.selectedGovernorate = '';
    cubit.isCalculateByLocation = false;
    cubit.isVisitCompleted = false;
    cubit.isAnnounceEvaluation = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Portal(
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Section
                      SizedBox(height: 20,),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                cubit.isCenterNotificationOn = false;
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (context) => LoginScreen()),
                                      (route) => false,
                                );
                              },
                              child: SvgPicture.asset(
                                'assets/icons/signOut.svg',
                              ),
                            ),
                            SizedBox(width: 15,),
                            InkWell(
                              onTap: () {
                                cubit.toggleCenterNotificationScreen(true);
                              },
                              child: SvgPicture.asset(
                                'assets/icons/notficationOff.svg',
                                width: 32,
                                height: 32,
                              ),
                            ),
                            SizedBox(width: 15,),
                            InkWell(
                              onTap: (){},
                              child: SvgPicture.asset(
                                'assets/icons/add.svg',
                                height: 32,
                                width: 32,
                              ),
                            ),
                            Spacer(),
                            Text(
                              'المراكز',
                              style: StyleManager.primeStyle.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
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
                                        padding: const EdgeInsets.only(
                                          right: 14.0,
                                        ),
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
                            onTap: () => toggleBottomSheet(),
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
                      BuildCondition(
                        condition: true, // غيرها حسب حالتك
                        builder: (context) => ListView.separated(
                          clipBehavior: Clip.none,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (context, index) => adminServiceCenterCard(
                            context: context,
                            name: 'الميكانيكي',
                            address: 'مدينة نصر - القاهرة',
                            rating: 4.5,
                            imagePath: 'assets/images/testServices.png',
                            reviewCount: 100,
                            serviceType: 'مركز خدمة',
                            isSwitched: switchStates[index],
                            onSwitchChanged: (value) {
                              setState(() {
                                switchStates[index] = value;
                              });
                            },
                          ),
                          separatorBuilder: (context, index) => SizedBox(height: 10),
                          itemCount: switchStates.length,
                        ),
                        fallback: (context) => Center(
                          child: CircularProgressIndicator(color: ColorManager.primeColor),
                        ),
                      ),
                      SizedBox(height: 15),

                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void toggleBottomSheet() {
    if (cubit.isBottomSheetShown) {
      Navigator.pop(context);
      cubit.changeBottomSheetState(isShow: false);
    } else {
      PersistentBottomSheetController?
      bottomSheetController = scaffoldKey.currentState?.showBottomSheet(
            (context) => BlocBuilder<AppCubit, AppStates>(
          builder: (context, state) {
            var cubit = AppCubit.get(context);
            return Container(
              height:
              cubit.isCalculateByLocation
                  ? MediaQuery.of(context).size.height * 0.5
                  : MediaQuery.of(context).size.height * 0.35,
              width: double.infinity,
              decoration: BoxDecoration(color: ColorManager.primeColor),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      'تصفية',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Flexible(
                      child: Column(
                        children: [
                          buildCheckboxTile(
                            'الأعلى تقييم',
                            cubit.isAnnounceEvaluation,
                                (value) =>
                                cubit.changeAnnounceEvaluation(value ?? false),
                          ),
                          Container(
                            height: 1,
                            width: double.infinity,
                            color: Colors.white,
                          ),
                          buildCheckboxTile(
                            'حسب الموقع',
                            cubit.isCalculateByLocation,
                                (value) =>
                                cubit.changeCalculateByLocation(value ?? false),
                          ),
                          SizedBox(height: 5),
                          if (cubit.isCalculateByLocation)
                            defaultDropdownField(
                              context: context,
                              isHeadText: false,
                              selectedValue: cubit.selectedGovernorate,
                              items: cubit.districtsByGovernorate.keys.toList(),
                              headText: '',
                              hintText: '     المحافظة',
                              validator:
                                  (value) =>
                              value == null
                                  ? 'برجاء اختيار المحافظة'
                                  : null,
                              onChanged: (value) {
                                setState(() {
                                  cubit.selectedGovernorate = value;
                                  cubit.selectedDistrict = null;
                                  cubit.emit(ChangeFilterState());
                                });
                              },
                            ),
                          if (cubit.isCalculateByLocation) SizedBox(height: 10),
                          if (cubit.isCalculateByLocation)
                            defaultDropdownField(
                              context: context,
                              isHeadText: false,
                              selectedValue: cubit.selectedDistrict,
                              items:
                              cubit.selectedGovernorate != null
                                  ? cubit.districtsByGovernorate[cubit
                                  .selectedGovernorate!]!
                                  : [],
                              headText: '',
                              hintText: '     المنطقة',
                              validator:
                                  (value) =>
                              value == null
                                  ? 'برجاء اختيار المحافظة'
                                  : null,
                              onChanged: (value) {
                                setState(() {
                                  cubit.selectedDistrict = value;
                                });
                              },
                            ),
                          cubit.isCalculateByLocation
                              ? SizedBox(height: 25)
                              : SizedBox(height: 10),
                          loginButton(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            bgColor: Colors.white,
                            radiusColor: Colors.white,
                            textButton: 'بحث',
                            textColor: ColorManager.primeColor,
                          ),
                          SizedBox(height: 5),
                          loginButton(
                            onTap: () {
                              cubit.clearFilters();
                              Navigator.pop(context);
                            },
                            bgColor: Colors.transparent,
                            radiusColor: Colors.transparent,
                            textButton: 'إلغاء',
                            textColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );

      cubit.changeBottomSheetState(isShow: true);
      bottomSheetController?.closed.then((_) {
        cubit.changeBottomSheetState(isShow: false);
      });
    }
  }

}

class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width / 2.5, 0)
      ..lineTo(size.width, size.height+5)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
