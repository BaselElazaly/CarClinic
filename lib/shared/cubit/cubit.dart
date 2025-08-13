import 'package:cars_project/shared/cubit/states.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../modules/Admin/Centers/centers.dart';
import '../../modules/Admin/Settings/settings.dart';
import '../../modules/Admin/Users/users.dart';
import '../../modules/Center/centerOrders.dart';
import '../../modules/Center/center.dart';
import '../../modules/Home/home.dart';
import '../../modules/Order/order.dart';
import '../../modules/Services/servicesScreen.dart';
import '../../modules/Vehicles/vehicles.dart';
import '../components/constans.dart';
import '../network/local/cashHelper.dart';
import '../network/remote/dio_helper.dart';

// Cubit
class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialStates());

  //Login Methods
  String? emailErrorMessage;
  String? passwordErrorMessage;

  Future<void> userLogin({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    emit(LoginLoading());

    emailErrorMessage = null;
    passwordErrorMessage = null;

    Response? response;

    try {
      response = await DioHelper.postData(
        url: 'Api/V1/Auth/SignIn',
        data: {
          "email": email,
          "password": password,
        },
      );

      final data = response?.data["data"];
      final accessToken = data["accessToken"];
      final refreshToken = data["refreshToken"]["refreshTokenstring"];

      if (accessToken != null && accessToken.isNotEmpty) {
        DioHelper.setToken(accessToken);
      }

      // لو فعل المستخدم "تذكرني" خزّن الحالة
      if (rememberMe) {
        await CacheHelper.saveBool(key: "rememberMe", value: true);
        await CacheHelper.saveString(key: "email", value: email);
        await CacheHelper.saveString(key: "password", value: password);
        await CacheHelper.saveString(key: "accessToken", value: accessToken);
        await CacheHelper.saveString(key: "refreshToken", value: refreshToken);
      } else {
        await CacheHelper.saveBool(key: "rememberMe", value: false);
        await CacheHelper.removeData(key: "email");
        await CacheHelper.removeData(key: "password");
        await CacheHelper.removeData(key: "accessToken");
        await CacheHelper.removeData(key: "refreshToken");
      }




      emit(LoginSuccess(accessToken, refreshToken));


    } catch (e) {
      if (e is DioError) {
        final errorResponse = e.response;
        final errorMsg = errorResponse?.data["message"] ?? "حصل خطأ";

        if (errorMsg.contains("البريد الإلكتروني")) {
          emailErrorMessage = errorMsg;
        } else if (errorMsg.contains("كلمة المرور")) {
          passwordErrorMessage = errorMsg;
        }

        emit(LoginError(errorMsg));
      } else {
        emit(LoginError("حصل خطأ غير متوقع"));
      }
    }
  }
  void clearEmailError() {
    emailErrorMessage = null;
    emit(AppErrorCleared()); // State فاضي لتحديث الواجهة
  }

  void clearPasswordError() {
    passwordErrorMessage = null;
    emit(AppErrorCleared());
  }



  //Token Methods
  Future<bool> validateAccessToken(String token) async {
    try {
      final response = await DioHelper.dio!.post(
        'Api/V1/Auth/ValidateToken',
        data: {'accessToken': token},
      );
      return response.data['succeeded'] == true;
    } catch (e) {
      return false;
    }
  }
  Future<Map<String, String>?> refreshTokens(String refreshToken) async {
    try {
      final response = await DioHelper.dio!.post(
        'Api/V1/Auth/RefreshToken',
        data: {'refreshToken': refreshToken},
      );
      if (response.data['succeeded'] == true) {
        return {
          'accessToken': response.data['data']['accessToken'],
          'refreshToken': response.data['data']['refreshToken']['refreshTokenstring'],
        };
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }



//Sign Up Methods
  void userRegister({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String phone,
    required String district,
    required String governorate,
  }) {
    emit(RegisterLoadingState());

    DioHelper.postData(
      url: REGISTER,
      data: {
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
        'phone': phone,
        'district': district,
        'governorate': governorate,
      },
    ).then((value) async {
      print(value?.data);

      // لو الرد فيه success = false أو message فيها تحذير
      if (value?.data != null && value?.data['success'] == false) {
        String errorMessage = value?.data['message'] ?? 'حدث خطأ غير متوقع';
        emit(RegisterErrorState(errorMessage));
        return;
      }

      await savePendingVerification(true);
      await saveEmail(email);
      emit(RegisterSuccessState());
    }).catchError((error) {
      String errorMessage = 'حدث خطأ أثناء التسجيل';

      // لو الخطأ جاي من السيرفر (status code 400 أو 409)
      if (error is DioException) {
        if (error.response != null && error.response?.data != null) {
          if (error.response?.data is Map &&
              error.response?.data['message'] != null) {
            errorMessage = error.response?.data['message'];
          } else {
            errorMessage = error.response?.statusMessage ?? errorMessage;
          }
        }
      }

      print(error.toString());
      emit(RegisterErrorState(errorMessage));
    });
  }

  Future<void> savePendingVerification(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isPendingVerification', value);
  }

  Future<void> saveEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('pending_email', email);
  }

  Future<void> clearPendingVerification() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isPendingVerification', false);
  }



//AuthCode Methods
  String? serverErrorMessage;

  void confirmEmailByCode({
    required String email,
    required String code,
  }) {
    emit(ConfirmEmailLoadingState());

    DioHelper.postData(
      url: "Api/V1/Auth/ConfirmEmailByCodeAsync",
      data: {
        "email": email,
        "code": code,
      },
    ).then((value) async {
      serverErrorMessage = null; // مسح أي خطأ سابق
        await clearPendingVerification();
      emit(ConfirmEmailSuccessState());
    }).catchError((error) {
      serverErrorMessage = "حدث خطأ ما";

      if (error is DioException) {
        if (error.response?.data != null) {
          serverErrorMessage = error.response?.data["message"] ?? serverErrorMessage;
        }
      }

      emit(ConfirmEmailErrorState(serverErrorMessage!));
    });
  }

  void resentCode({required String email}) {
    emit(ResentCodeLoadingState());

    DioHelper.postData(
      url: "Api/V1/Auth/ResentCode",
      data: {
        "email": email,
      },
    ).then((value) {
      print(value?.data);
      emit(ResentCodeSuccessState());
    }).catchError((error) {
      String errorMsg = "حدث خطأ ما";

      if (error is DioException) {
        if (error.response?.data != null) {
          errorMsg = error.response?.data["message"] ?? errorMsg;
        }
      }

      emit(ResentCodeErrorState(errorMsg));
    });
  }








  static AppCubit get(context) => BlocProvider.of(context);
   bool isButtonOff = true;
   bool isCenterRegistered = false;
   bool isNotificationOn = false;
   bool isCenterNotificationOn = false;
  void toggleButtonState() {
    isButtonOff = !isButtonOff;
    emit(ChangeButtonStateScreenState());
  }
  void toggleNotificationScreen(bool value) {
    isNotificationOn = value;
    emit(ChangeNotificationScreenState()); // اعمل ستايت جديد
  }
  void toggleCenterNotificationScreen(bool value) {
    isCenterNotificationOn = value;
    emit(ChangeCenterNotificationScreenState()); // اعمل ستايت جديد
  }
  final List<String> centerPopTexts = ['طلب تسجيل مركز','ادارة المركز'];

  int currentIndex = 0;
  int currentCenterIndex = 1;
  int currentAdminIndex = 2;
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  final List<Widget> screens = [
    HomeScreen(),
    ServicesScreen(),
    OrderScreen(),
    VehiclesScreen(),
  ];
  final List<Widget> centerScreens = [
    CenterScreen(),
    CenterOrders(),
  ];
  final List<Widget> adminScreens = [
    Placeholder(),
    UsersScreen(),
    Placeholder(),
  ];

  // أيقونات غير مفعلة (unselected)
  final List<String> unselectedIcons = [
    'assets/icons/home.svg',
    'assets/icons/services.svg',
    'assets/icons/orders.svg',
    'assets/icons/vehicles.svg',
  ];

  // أيقونات مفعلة (selected)
  final List<String> selectedIcons = [
    'assets/icons/home_active.svg',
    'assets/icons/services_active.svg',
    'assets/icons/orders_active.svg',
    'assets/icons/vehicles_active.svg',
  ];

  final List<String> labels = [
    'الرئيسية',
    'الخدمات',
    'طلباتي',
    'مركباتي'
  ];

  final List<String> unselectedCenterIcons = [
    'assets/icons/home.svg',
    'assets/icons/orders.svg',
  ];

  final List<String> selectedCenterIcons = [
    'assets/icons/home_active.svg',
    'assets/icons/orders_active.svg',
  ];

  final List<String> centerLabels = [
    'المركز',
    'طلبات المركز',
  ];

  final List<String> unselectedAdminIcons = [
      'assets/icons/unSelectedStores.svg',
      'assets/icons/unSelectedUsers.svg',
      'assets/icons/unSelectedSettings.svg',
  ];

  final List<String> selectedAdminIcons = [
      'assets/icons/selectedStores.svg',
      'assets/icons/selectedUsers.svg',
      'assets/icons/selectedSettings.svg',
  ];

  final List<String> adminLabels = [
      'المراكز',
      'العملاء',
      'إعدادات الموقع',
  ];

  void changeNavBarIndex(int index) {
    currentIndex = index;
    navigatorKey.currentState?.pushReplacement(
      MaterialPageRoute(builder: (_) => screens[index]),
    );
    emit(AppBottomNavState());
  }

  List<BottomNavigationBarItem> get bottomItems {
    return List.generate(selectedIcons.length, (index) {
      final bool isSelected = currentIndex == index;

      return BottomNavigationBarItem(
        icon: Container(
          padding: const EdgeInsets.only(top: 8),
          child: SvgPicture.asset(
            isSelected ? selectedIcons[index] : unselectedIcons[index],
            width: 28,
            height: 28,
          ),
        ),
        label: labels[index],
      );
    });
  }

  void changeNavBarCenterIndex(int index) {
      currentCenterIndex = index;
      navigatorKey.currentState?.pushReplacement(
        MaterialPageRoute(builder: (_) => centerScreens[index]),
      );
      emit(AppBottomNavState());
    }

    List<BottomNavigationBarItem> get centerBottomItems {
      return List.generate(selectedCenterIcons.length, (index) {
        final bool isSelected = currentCenterIndex == index;

        return BottomNavigationBarItem(
          icon: Container(
            padding: const EdgeInsets.only(top: 8),
            child: SvgPicture.asset(
              isSelected ? selectedCenterIcons[index] : unselectedCenterIcons[index],
              width: 28,
              height: 28,
            ),
          ),
          label: centerLabels[index],
        );
      });
    }


  void changeNavBarAdminIndex(int index) {
    currentAdminIndex = index;
    navigatorKey.currentState?.pushReplacement(
      MaterialPageRoute(builder: (_) => adminScreens[index]),
    );
    emit(AppBottomNavState());
  }

  List<BottomNavigationBarItem> get adminBottomItems {
    return List.generate(selectedAdminIcons.length, (index) {
      final bool isSelected = currentAdminIndex == index;

      return BottomNavigationBarItem(
        icon: Container(
          padding: const EdgeInsets.only(top: 8),
          child: SvgPicture.asset(
            isSelected ? selectedAdminIcons[index] : unselectedAdminIcons[index],
            width: 28,
            height: 28,
          ),
        ),
        label: adminLabels[index],
      );
    });
  }


  bool isBottomSheetShown = false;
  void changeBottomSheetState({required bool isShow}) {
    if (isBottomSheetShown != isShow) {
      isBottomSheetShown = isShow;
      emit(ButtonChangeState());
    }
  }

  bool isVisitCompleted = false;
  bool isAnnounceEvaluation = false;
  bool isCalculateByLocation = false;

  void changeVisitCompleted(bool value) {
    isVisitCompleted = value;
    emit(ChangeFilterState());
  }

  void changeAnnounceEvaluation(bool value) {
    isAnnounceEvaluation = value;
    emit(ChangeFilterState());
  }

  void changeCalculateByLocation(bool value) {
    isCalculateByLocation = value;
    if (!value) {
      selectedGovernorate = null;
      selectedDistrict = null;
    }
    emit(ChangeFilterState());
  }

  void clearFilters() {
    isAnnounceEvaluation = false;
    isVisitCompleted = false;
    isCalculateByLocation = false;
    selectedGovernorate = null;
    selectedDistrict = null;
    emit(ChangeFilterState());
  }

  final Map<String, List<String>> districtsByGovernorate = {
    'الأقصر': ['البعيرات', 'الطود', 'نجع المهيدات'],
    'الإسكندرية': ['الجمرك', 'الشرق', 'العامرية', 'العجمي', 'المنتزة', 'الوسط', 'برج العرب'],
    'الإسماعيلية': ['الإسماعيلية', 'التل الكبير', 'القصاصين', 'القنطرة شرق', 'القنطرة غرب', 'أبو صوير', 'فايد'],
    'البحر الأحمر': ['الغردقة', 'القصير', 'راس غارب', 'سفاجا', 'شلاتين', 'مرسى علم'],
    'البحيرة': ['الدلنجات', 'الرحمانية', 'المحمودية', 'النوبارية الجديدة', 'ايتاي البارود', 'أبو المطامير', 'أبو حمص', 'إدكو', 'حوش عيسى', 'دمنهور', 'رشيد', 'شبراخيت', 'كفر الدوار', 'كوم حمادة', 'وادي النطرون'],
    'الجيزة': ['اطفيح', 'البدرشين', 'الدقي', 'السادس من اكتوبر', 'الصف', 'العياط', 'المهندسين', 'الواحات البحرية', 'امبابة', 'حي الهرم', 'حي فيصل', 'مركز الجيزة'],
    'الدقهلية': ['الجمالية', 'السنبلاوين', 'الكردي', 'المطرية', 'المنزلة', 'المنصورة', 'أجا', 'بلقاس', 'بنى عبيد', 'تمى الأمديد', 'جمصة', 'دكرنس', 'شربين', 'طلخا', 'منية النصر', 'ميت سلسيل', 'ميت غمر', 'نبروه'],
    'السادس من اكتوبر': ['الحي الأول', 'الحي التاسع', 'الحي الثالث', 'الحي الثامن', 'الحي الثاني', 'الحي الثاني عشر', 'الحي الحادي عشر', 'الحي الخامس', 'الحي الرابع', 'الحي السابع', 'الحي السادس', 'الحي العاشر'],
    'السويس': ['الأربعين', 'الجناين', 'السويس', 'عتاقة'],
    'الشرقية': ['الإبراهيمية', 'الحسينية', 'الزقازيق', 'الصالحية', 'العاشر من رمضان', 'القرين', 'أبو حماد', 'أبو كبير', 'أولاد صقر', 'بلبيس', 'ديرب نجم', 'فاقوس', 'كفر صقر', 'مشتول السوق', 'منيا القمح', 'ههيا','القنايات'],
    'الغربية': ['السنطة', 'المحلة الكبرى - حي أول', 'المحلة الكبرى - حي ثاني', 'بسيون', 'زفتى', 'سمنود', 'طنطا - حي أول', 'طنطا - حي ثاني', 'قطور', 'كفر الزيات'],
    'الفيوم': ['الفيوم', 'أبشواي', 'أطسا', 'سنورس', 'طامية'],
    "القاهرة": ["البساتين ودار السلام", "التبين", "الخليفة و المقطم", "الزاوية الحمراء", "الزيتون", "الساحل", "السلام", "السيدة زينب", "الشرابية", "المرج", "المطرية", "المعادي", "الموسكي", "النزهة", "الوايلي", "باب الشعرية", "حدائق القبة", "حلوان", "روض الفرج", "شبرا", "عابدين", "عين شمس", "غرب القاهرة", "مدينة نصر - شرق", "مدينة نصر - غرب", "مصر الجديدة", "مصر القديمة", "منشأة ناصر", "وسط القاهرة"],
    "القليوبية": ["الخانكة", "القناطر الخيرية", "بنها","العسل", "شبرا الخيمة", "شبين القناطر", "طوخ", "قليوب", "كفر شكر"],
    "المنوفية": ["أشمون", "الباجور", "الشهداء", "بركة السبع", "تلا", "سرس الليان", "شبين الكوم", "قويسنا", "مدينة السادات", "منوف"],
    "المنيا": ["أبو قرقاص", "العدوة", "المنيا", "المنيا الجديدة", "بني مزار", "دير مواس", "سمالوط", "مطاي", "مغاغة", "ملوي"],
    "الوادي الجديد": ["الخارجة", "الداخلة", "الفرافرة"],
    "أسوان": ["أسوان", "إدفو", "دراو", "كوم امبو", "نصر النوبة"],
    "أسيوط": ["أبنوب", "أبو تيج", "أسيوط", "البداري", "الغنايم", "الفتح", "ديروط", "ساحل سليم", "صدفا", "قوصية", "منفلوط"],
    "بني سويف": ["أهناسيا", "الفشن", "الواسطى", "ببا", "بني سويف", "سمسطا", "مدينة ناصر"],
    "بورسعيد": ["حي الجنوب", "حي الزهور", "حي الشرق", "حي الضواحي", "حي العرب", "حي المناخ", "حي بورفؤاد"],
    "جنوب سيناء": ["دهب", "رأس سدر", "شرم الشيخ", "طابا", "نخل", "نويبع"],
    "حلوان": ["التبين", "المعصرة", "النهضة والهايكستب", "حي المستقبل.( مدينة 15 مايو سابقا)", "عين حلوان", "مدينة المعادى", "مركز ومدينة أطفيح", "مركز ومدينة الصف"],
    "دمياط": ["الزرقا", "دمياط", "فارسكور", "كفر سعد"],
    "سوهاج": ["أخميم", "البلينا", "المراغة", "المنشاة", "جرجا", "جهينة", "دار السلام", "ساقلتا", "سوهاج", "طما", "طهطا"],
    "شمال سيناء": ["الحسنة", "الشيخ زويد", "العريش", "بئر العبد", "رفح", "نخل"],
    "قنا": ["أبو تشت", "أرمنت", "إسنا", "الأقصر", "الوقف", "دشنا", "فرشوط", "قفط", "قنا", "قوص", "نجع حمادي", "نقادة"],
    "كفر الشيخ": ["الحامول", "الرياض", "بلطيم", "بيلا", "دسوق", "سيدي سالم", "فوة", "قلين", "كفر الشيخ", "مطوبس"],
    "مطروح": ["الحمام", "السلوم", "الضبعة", "العلمين", "النجيلة", "براني", "سيوة", "مطروح"],
  };
  String? selectedGovernorate ;
  String? selectedDistrict ;

  int currentOrderTabIndex = 0; // 0 = قيد التنفيذ, 1 = السابق
  void changeOrderTab(int index) {
    currentOrderTabIndex = index;
    emit(ChangeOrderTabState());
  }


}