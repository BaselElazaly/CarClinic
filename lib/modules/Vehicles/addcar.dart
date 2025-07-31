import 'dart:io';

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

class AddCarScreen extends StatefulWidget {
  const AddCarScreen({super.key});

  @override
  State<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formkey = GlobalKey<FormState>();
  var carNumberController = TextEditingController();
  var plateNumberController = TextEditingController();
  var plateController = TextEditingController();
  var forwardLicenseController = TextEditingController();
  var backwardLicenseController = TextEditingController();
  XFile? plateImage;
  XFile? forwardLicenseImage;
  XFile? backwardLicenseImage;
  XFile? carImage;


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
                                    builder: (context) => AppLayout(),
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
                          'إضافة سيارة',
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
                              carImage = picked;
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
                            child: carImage == null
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
                                  File(carImage!.path),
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
                            controller: carNumberController,
                            hintText: '',
                            headText: 'رقم الشاسيه',
                            fontFamily: 'Montserrat',
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل رقم الشاسيه';
                              }
                              if (value.length != 17) {
                                return 'رقم الشاسيه يجب أن يكون 17 حرفًا';
                              }
                              if (!RegExp(r'^[A-HJ-NPR-Z0-9]+$').hasMatch(value.toUpperCase())) {
                                return 'رقم الشاسيه يجب أن يحتوي على حروف وأرقام فقط بدون رموز';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10,),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: plateNumberController,
                            hintText: '',
                            headText: 'رقم اللوحة',
                            fontFamily: 'GE',
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل رقم اللوحة';
                              }
                              // نحذف كل المسافات مؤقتًا ونتحقق من الشكل
                              final cleaned = value.replaceAll(' ', '');
                              // لازم يكون 3 حروف + 1 لـ 4 أرقام
                              final regex = RegExp(r'^[\u0621-\u064A]{3}\d{1,4}$');
                              if (!regex.hasMatch(cleaned)) {
                                return 'رقم اللوحة يجب أن يحتوي على 3 حروف عربية و1-4 أرقام (مثال: س م ن 1234)';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10,),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: plateController,
                            headText: 'صورة اللوحة',
                            hintText: 'رفع الصورة',
                            isClickable: true,
                            readOnly: true,
                            suffixIcon: InkWell(
                              onTap: () async {
                                final ImagePicker picker = ImagePicker();
                                final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
                                if (picked != null) {
                                  plateImage = picked;
                                  plateController.text = 'تم رفع الصورة';
                                  setState(() {});
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: SvgPicture.asset(
                                    plateImage == null
                                        ? 'assets/icons/upload.svg'
                                        : 'assets/icons/uploaded.svg',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (plateImage == null) {
                                return 'من فضلك ارفع صورة اللوحة';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10,),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: forwardLicenseController,
                            headText: 'رخصة القيادة ( وجه )',
                            hintText: 'رفع الصورة',
                            isClickable: true,
                            readOnly: true,
                            suffixIcon: InkWell(
                              onTap: () async {
                                final ImagePicker picker = ImagePicker();
                                final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
                                if (picked != null) {
                                  forwardLicenseImage = picked;
                                  forwardLicenseController.text = 'تم رفع الصورة';
                                  setState(() {});
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: SvgPicture.asset(
                                    forwardLicenseImage == null
                                        ? 'assets/icons/upload.svg'
                                        : 'assets/icons/uploaded.svg',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (forwardLicenseImage == null) {
                                return 'من فضلك ارفع صورة رخصة القيادة (وجه)';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10,),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: backwardLicenseController,
                            headText: 'رخصة القيادة ( ظهر )',
                            hintText: 'رفع الصورة',
                            isClickable: true,
                            readOnly: true,
                            suffixIcon: InkWell(
                              onTap: () async {
                                final ImagePicker picker = ImagePicker();
                                final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
                                if (picked != null) {
                                  backwardLicenseImage = picked;
                                  backwardLicenseController.text = 'تم رفع الصورة';
                                  setState(() {});
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: SvgPicture.asset(
                                    backwardLicenseImage == null
                                        ? 'assets/icons/upload.svg'
                                        : 'assets/icons/uploaded.svg',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (backwardLicenseImage == null) {
                                return 'من فضلك ارفع صورة رخصة القيادة (ظهر)';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          child: defaultDropdownField(
                            context: context,
                            selectedValue: '',
                            hintText: '     اختر',
                            hintTextColor: Color(0xFF94A3B8),
                            items: [],
                            headText: 'الماركة',
                            validator:
                                (value) =>
                            value == null
                                ? 'برجاء اختيار الماركة'
                                : null,
                            onChanged: (value){},
                            isHeadText: true,
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          child: defaultDropdownField(
                            context: context,
                            selectedValue: '',
                            hintText: '     اختر',
                            hintTextColor: Color(0xFF94A3B8),
                            items: [],
                            headText: 'الموديل',
                            validator:
                                (value) =>
                            value == null
                                ? 'برجاء اختيار الموديل'
                                : null,
                            onChanged: (value){},
                            isHeadText: true,
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          child: defaultDropdownField(
                            context: context,
                            selectedValue: '',
                            hintText: '     اختر',
                            hintTextColor: Color(0xFF94A3B8),
                            items: [],
                            fontFamily: 'GE',
                            headText: 'السنة',
                            validator:
                                (value) =>
                            value == null
                                ? 'برجاء اختيار السنة'
                                : null,
                            onChanged: (value){},
                            isHeadText: true,
                          ),
                        ),
                        SizedBox(height: 30),
                        Container(
                          child: loginButton(
                            onTap: () {
                              if (formkey.currentState?.validate() ?? false) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AppLayout(),
                                  ),
                                      (route) => false,
                                );
                              }
                            },
                            bgColor: ColorManager.primeColor,
                            radiusColor: ColorManager.primeColor,
                            textButton: 'إضافة',
                            textColor: Colors.white,
                          ),
                        ),
                        SizedBox(height: 20,)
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
