import 'package:cars_project/modules/Login/Verfication.dart';
import 'package:cars_project/modules/Login/login.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/components/components.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var phoneNumController = TextEditingController();
  var password2Controller = TextEditingController();
  var governorateController = TextEditingController();
  var areaController = TextEditingController();
  final emailFieldKey = GlobalKey<FormFieldState>();
  final passwordFieldKey = GlobalKey<FormFieldState>();
  final passwordFieldKey2 = GlobalKey<FormFieldState>();
  String? selectedGovernorate;
  String? selectedDistrict;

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

  bool isWriting = false;
  bool isWriting2 = false;
  bool isPasswordVisible = false;
  var formkey = GlobalKey<FormState>();
  var scafoldkey = GlobalKey<ScaffoldState>();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {
          if (state is RegisterSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Registered Successfully')),
            );
            // Navigate if needed
            Navigator.push(
              context,
              PageRouteBuilder(
                transitionDuration: Duration(milliseconds: 300),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return FadeTransition(
                    opacity: CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOut, // زي ease-out
                    ),
                    child: child,
                  );
                },
                pageBuilder: (context, animation, secondaryAnimation) => VerificationScreen(emailText: emailController.text, isFromSignUp: true,),
              ),
            );
          }
          if (state is RegisterErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          var cubit = AppCubit.get(context);
          return Scaffold(
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          child: Form(
                            key: formkey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 10,),
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: InkWell(
                                    onTap: (){
                                      Navigator.pop(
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
                                          pageBuilder: (context, animation, secondaryAnimation) => LoginScreen(),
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
                                        Icon(Icons.arrow_forward, size: 20, color: Color(0xFF475569),)
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.05),
                                Text(
                                  'انضم إلينا',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 28,
                                    color: ColorManager.primeColor,
                                  ),
                                ),
                                SizedBox(height: 30),
                                customFormField(
                                  context: context,
                                  controller: firstNameController,
                                  hintText: null,
                                  headText: 'الاسم الأول',
                                  keyboardType: TextInputType.name,
                                  validator:  (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return 'من فضلك ادخل الاسم الأول';
                                    }
                                    return null;
                                  },),
                                SizedBox(height: 16,),
                                customFormField(
                                  context: context,
                                  controller: lastNameController,
                                  hintText: null,
                                  headText: 'الاسم الأخير',
                                  keyboardType: TextInputType.name,
                                  validator:  (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return 'من فضلك ادخل الاسم الأخير';
                                    }
                                    return null;
                                  },),
                                SizedBox(height: 16,),
                                customFormField(
                                  context: context,
                                  formFieldKey: emailFieldKey,
                                  headText: 'البريد الإلكتروني',
                                  controller: emailController,
                                  isPassword: false,
                                  keyboardType: TextInputType.emailAddress,
                                  hintText: null,
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return 'من فضلك ادخل البريد الإلكتروني';
                                    }
                                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                                      return 'من فضلك ادخل ايميل صحيح';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16,),
                                customFormField(
                                  context: context,
                                  controller: phoneNumController,
                                  hintText: null,
                                  isContactField: true,
                                  headText: 'رقم التواصل',
                                  keyboardType: TextInputType.phone,
                                  validator:  (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return 'من فضلك أدخل رقم للتواصل';
                                    }
                                    final isNumeric = RegExp(r'^[0-9]+$');
                                    if (!isNumeric.hasMatch(value)) {
                                      return 'رقم التواصل يجب أن يحتوي على أرقام فقط';
                                    }

                                    // طول الرقم
                                    if (value.length != 11) {
                                      return 'رقم التواصل يجب أن يكون 11 رقمًا';
                                    }
                                    if (!value.startsWith('01')) {
                                      return 'رقم التواصل يجب أن يبدأ بـ 01';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16,),
                                defaultFormField(
                                  context: context,
                                  formFieldKey: passwordFieldKey,
                                  controller: passwordController,
                                  hintText: 'يجب أن يحتوي على 8 أحرف.',
                                  headText: 'كلمة المرور',
                                  isObscureText: !isPasswordVisible,
                                  isPasswordField: true,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                      color: Color(0xFF475569),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        isPasswordVisible = !isPasswordVisible;
                                      });
                                    },
                                  ),
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return 'من فضلك ادخل كلمة المرور';
                                    }
                                    if (value.length < 8) {
                                      return 'كلمة المرور يجب أن تكون 8 أحرف أو أكثر';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16,),
                                defaultFormField(
                                  context: context,
                                  formFieldKey: passwordFieldKey2,
                                  controller: password2Controller,
                                  hintText: 'يجب أن يحتوي على 8 أحرف.',
                                  headText: 'تأكيد كلمة المرور',
                                  isObscureText: !isPasswordVisible,
                                  isPasswordField: true,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                      color: Color(0xFF475569),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        isPasswordVisible = !isPasswordVisible;
                                      });
                                    },
                                  ),
                                  validator: (String? value) {
                                    if (value == null || value.isEmpty) {
                                      return 'من فضلك ادخل كلمة المرور';
                                    }
                                    if (value != passwordController.text) {
                                      return 'كلمة المرور غير متطابقة';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16,),
                                defaultDropdownField(
                                  context: context,
                                  isHeadText: true,
                                  selectedValue: selectedGovernorate,
                                  items: districtsByGovernorate.keys.toList(),
                                  headText: 'المحافظة',
                                  validator: (value) => value == null ? 'برجاء اختيار المحافظة' : null,
                                  onChanged: (value) {
                                    print('Governorate selected: $value');
                                    setState(() {
                                      selectedGovernorate = value;
                                      selectedDistrict = null;
                                    });
                                  },),
                                SizedBox(height: 16,),
                                defaultDropdownField(
                                  context: context,
                                  isHeadText: true,
                                  selectedValue: selectedDistrict,
                                  items: selectedGovernorate != null
                                      ? districtsByGovernorate[selectedGovernorate!]!
                                      : [],
                                  headText: 'المنطقة',
                                  validator: (value) => value == null ? 'اختر المنطقة' : null,
                                  onChanged: (value) {
                                    print('District selected: $value');
                                    setState(() {
                                      selectedDistrict = value;
                                    });
                                  },),
                                SizedBox(height: 40,),
                                state is RegisterLoadingState
                                    ? CircularProgressIndicator(color: ColorManager.primeColor,)
                                    : loginButton(
                                  onTap: () {
                                    if (formkey.currentState?.validate() ?? false) {
                                      print({
                                        'firstName': firstNameController.text,
                                        'lastName': lastNameController.text,
                                        'email': emailController.text,
                                        'password': passwordController.text,
                                        'district': selectedDistrict,
                                        'governorate': selectedGovernorate,
                                        'phone': phoneNumController.text,
                                      });

                                      cubit.userRegister(
                                        firstName: firstNameController.text,
                                        lastName: lastNameController.text,
                                        email: emailController.text,
                                        password: passwordController.text,
                                        district: selectedDistrict!,
                                        governorate: selectedGovernorate!,
                                        phone: phoneNumController.text,
                                      );
                                    }
                                  },
                                  bgColor: ColorManager.primeColor,
                                  radiusColor: Colors.transparent,
                                  textButton: 'انضم إلينا',
                                  textColor: Colors.white,
                                ),
                                SizedBox(height: 20),
                                Text.rich(
                                  textAlign: TextAlign.center,
                                  TextSpan(
                                    text: 'من خلال الاستمرار، فإنك توافق على ',
                                    style: StyleManager.primeStyle.copyWith(fontSize: 12, color: Color(0xFF475569)),
                                    children: [
                                      TextSpan(
                                        text: 'شروط الخدمة وسياسة الخصوصية ',
                                        style: StyleManager.primeStyle.copyWith(
                                          fontSize: 12,
                                          color: Color(0xFF475569),
                                          decoration: TextDecoration.underline,
                                        ),
                                        recognizer: TapGestureRecognizer()..onTap = () {
                                        },
                                      ),
                                      TextSpan(
                                        text: ' الخاصة بنا',
                                        style: StyleManager.primeStyle.copyWith(
                                          fontSize: 12,
                                          color: Color(0xFF475569),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 40,)
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
    );
  }
}
