import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/cubit/states.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../shared/cubit/cubit.dart';
import '../Services/servicesScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isVisitCompleted = false;
  bool isAnnounceEvaluation = false;
  bool isCalculateByLocation = false;
  late AppCubit cubit;
  var scaffoldKey = GlobalKey<ScaffoldState>();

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
                                  Icon(Icons.keyboard_arrow_down_rounded, size: 24, color: ColorManager.primeColor,)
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
                    serviceCenterBuilder(),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'الخدمات المقترحة',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF475569),
                              fontWeight: FontWeight.w500,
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
                            child: Text(
                              'المزيد',
                              style: TextStyle(
                                height: 1.05,
                                fontSize: 16,
                                color: Color(0xFF475569),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: serviceCardBuilder(context),
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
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
                      ? MediaQuery.of(context).size.height * 0.58
                      : MediaQuery.of(context).size.height * 0.43,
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
                            'تمت زيارته',
                            cubit.isVisitCompleted,
                            (value) =>
                                cubit.changeVisitCompleted(value ?? false),
                          ),
                          Container(
                            height: 1,
                            width: double.infinity,
                            color: Colors.white,
                          ),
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
