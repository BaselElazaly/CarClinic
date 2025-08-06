import 'dart:io';

import 'package:cars_project/layout/CenterAppLayout.dart';
import 'package:cars_project/modules/Center/addNewBrand.dart';
import 'package:cars_project/modules/Vehicles/vehicles.dart';
import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../layout/AppLayout.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../Home/home.dart';

class CenterDetailesModifyScreen extends StatefulWidget {
  const CenterDetailesModifyScreen({super.key});

  @override
  State<CenterDetailesModifyScreen> createState() => _CenterDetailesModifyScreenState();
}

class _CenterDetailesModifyScreenState extends State<CenterDetailesModifyScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formkey = GlobalKey<FormState>();
  var centerNameController = TextEditingController();
  var phoneNumController = TextEditingController();
  var locationController = TextEditingController();

  XFile? centerImage;
  String? selectedGovernorate;
  String? selectedDistrict;

  List<String> selectedServices = [];
  List<String> selectedBrands = [];
  List<String> selectedModels = [];
  List<String> selectedPayments = [];
  ValueNotifier<bool> isServicesExpanded = ValueNotifier(false);
  ValueNotifier<bool> isBrandsExpanded = ValueNotifier(false);
  ValueNotifier<bool> isModelsExpanded = ValueNotifier(false);
  ValueNotifier<bool> isPaymentsExpanded = ValueNotifier(false);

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


  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    var cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Form(
                  key: formkey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(child: Container()),
                            InkWell(
                              onTap: () {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CenterAppLayout(),
                                  ),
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
                        SizedBox(height: 30),
                        Text(
                          'تعديل بيانات المركز',
                          style: StyleManager.primeStyle.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.w700
                          ),
                        ),
                        SizedBox(
                          height: 15,),
                        InkWell(
                            onTap: () async {
                              final ImagePicker picker = ImagePicker();
                              final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
                              if (picked != null) {
                                centerImage = picked;
                                setState(() {}); // علشان يعيد بناء الواجهة ويعرض الصورة
                              }
                            },
                            child: Container(
                              height: screenHeight * 0.2,
                              width: screenHeight * 0.2,
                              decoration: BoxDecoration(
                                color: ColorManager.secColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: centerImage == null
                                  ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/upload.svg',
                                    height: 67,
                                    width: 67,
                                  ),
                                  Text(
                                    'رفع الصورة',
                                    style: StyleManager.primeStyle.copyWith(
                                      fontSize: 12,
                                      color: Color(0xFF475569),
                                    ),
                                  ),
                                ],
                              )
                                  : Padding(
                                padding: const EdgeInsets.all(6),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.file(
                                    File(centerImage!.path),
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                ),
                              ),
                            )

                        ),
                        SizedBox(height: 20,),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: centerNameController,
                            hintText: '',
                            headText: 'اسم المركز',
                            fontFamily: 'Cairo',
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل اسم المركز';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10,),
                        Container(
                          child: customFormField(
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
                        ),
                        SizedBox(height: 10,),
                        defaultDropdownField(
                          context: context,
                          isHeadText: true,
                          selectedValue: selectedGovernorate,
                          hintText: 'اختر',
                          hintTextColor: Color(0xFF94A3B8),
                          items: districtsByGovernorate.keys.toList(),
                          headText: 'المحافظة',
                          validator: (value) => value == null ? 'برجاء اختيار المحافظة' : null,
                          onChanged: (value) {
                            setState(() {
                              selectedGovernorate = value;
                              selectedDistrict = null;
                            });
                          },),
                        SizedBox(height: 16,),
                        defaultDropdownField(
                          context: context,
                          isHeadText: true,
                          hintText: 'اختر',
                          hintTextColor: Color(0xFF94A3B8),
                          selectedValue: selectedDistrict,
                          items: selectedGovernorate != null
                              ? districtsByGovernorate[selectedGovernorate!]!
                              : [],
                          headText: 'المنطقة',
                          validator: (value) => value == null ? 'اختر المنطقة' : null,
                          onChanged: (value) {
                            setState(() {
                              selectedDistrict = value;
                            });
                          },),
                        SizedBox(height: 10,),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: locationController,
                            hintText: '',
                            headText: 'العنوان',
                            fontFamily: 'Cairo',
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل الموقع الحالي';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10,),
                        FormField<List<String>>(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'اختر عنصرًا على الأقل';
                            }
                            return null;
                          },
                          builder: (FormFieldState<List<String>> state) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                expansionMultiSelectDropdown(
                                  context: context,
                                  headText: 'التخصص',
                                  hintText: 'اختر',
                                  items:  ['الكل','خدمة السيارات','التزييت','البطاريات','البطاريات','الإطارات والعجلات','الدهان والتلميع','تنظيف السيارات','الزجاج','الأضواء','بيع قطع غيار'],
                                  selectedItems: selectedServices,
                                  onChanged: (newSelected) {
                                    setState(() {
                                      selectedServices = newSelected;
                                      state.didChange(newSelected); // ✅ مهم جداً
                                    });
                                  },
                                  isExpanded: isServicesExpanded,
                                ),
                                if (state.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0, right: 4),
                                    child: Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: Row(
                                        children: [
                                          Icon(Icons.info_outline, color: Colors.red, size: 18),
                                          SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              state.errorText ?? '',
                                              style: TextStyle(
                                                color: Colors.red,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        FormField<List<String>>(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'اختر عنصرًا على الأقل';
                            }
                            return null;
                          },
                          builder: (FormFieldState<List<String>> state) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                expansionMultiSelectDropdown(
                                    context: context,
                                    headText: 'الماركات',
                                    hintText: 'اختر',
                                    items:  ['الكل','KIA','SKODA','FIAT','CHEVROLET','HONDA'],
                                    selectedItems: selectedBrands,
                                    onChanged: (newSelected) {
                                      setState(() {
                                        selectedBrands = newSelected;
                                        state.didChange(newSelected); // ✅ مهم جداً
                                      });
                                    },
                                    isExpanded: isBrandsExpanded,
                                    showMoreButton: true,
                                    onMoreTap: (){
                                      Navigator.of(context, rootNavigator: true).push(
                                        MaterialPageRoute(
                                          builder:
                                              (context) => AddBrandScreen(),
                                        ),
                                      );
                                    }
                                ),
                                if (state.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0, right: 4),
                                    child: Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: Row(
                                        children: [
                                          Icon(Icons.info_outline, color: Colors.red, size: 18),
                                          SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              state.errorText ?? '',
                                              style: TextStyle(
                                                color: Colors.red,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        FormField<List<String>>(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'اختر عنصرًا على الأقل';
                            }
                            return null;
                          },
                          builder: (FormFieldState<List<String>> state) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                expansionMultiSelectDropdown(
                                    context: context,
                                    headText: 'الموديل',
                                    hintText: 'اختر',
                                    items:  ['الكل','KIA','SKODA','FIAT','CHEVROLET','HONDA'],
                                    selectedItems: selectedModels,
                                    onChanged: (newSelected) {
                                      setState(() {
                                        selectedModels = newSelected;
                                        state.didChange(newSelected); // ✅ مهم جداً
                                      });
                                    },
                                    isExpanded: isModelsExpanded,
                                    showMoreButton: true,
                                    onMoreTap: (){
                                      Navigator.of(context, rootNavigator: true).push(
                                        MaterialPageRoute(
                                          builder:
                                              (context) => AddBrandScreen(),
                                        ),
                                      );
                                    }
                                ),
                                if (state.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0, right: 4),
                                    child: Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: Row(
                                        children: [
                                          Icon(Icons.info_outline, color: Colors.red, size: 18),
                                          SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              state.errorText ?? '',
                                              style: TextStyle(
                                                color: Colors.red,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        FormField<List<String>>(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'اختر عنصرًا على الأقل';
                            }
                            return null;
                          },
                          builder: (FormFieldState<List<String>> state) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                expansionMultiSelectDropdown(
                                  context: context,
                                  headText: 'نظام الدفع',
                                  hintText: 'اختر',
                                  items:   ['الكل','كاش بعد الخدمة','المحافظ الإلكترونية','انستاباي','بطاقة الخصم/ الإئتمان','نظام التقسيط'],
                                  selectedItems: selectedPayments,
                                  onChanged: (newSelected) {
                                    setState(() {
                                      selectedPayments = newSelected;
                                      state.didChange(newSelected); // ✅ مهم جداً
                                    });
                                  },
                                  isExpanded: isPaymentsExpanded,
                                ),
                                if (state.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0, right: 4),
                                    child: Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: Row(
                                        children: [
                                          Icon(Icons.info_outline, color: Colors.red, size: 18),
                                          SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              state.errorText ?? '',
                                              style: TextStyle(
                                                color: Colors.red,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        SizedBox(height: 30),
                        Container(
                          child: loginButton(
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CenterAppLayout(),
                                ),
                                    (route) => false,
                              );
                              if (formkey.currentState?.validate() ?? false) {

                              }
                            },
                            bgColor: ColorManager.primeColor,
                            radiusColor: ColorManager.primeColor,
                            textButton: 'تعديل',
                            textColor: Colors.white,
                          ),
                        ),
                        SizedBox(height: 30,)
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
