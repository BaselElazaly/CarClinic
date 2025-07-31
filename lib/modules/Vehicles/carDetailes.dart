import 'dart:io';

import 'package:cars_project/modules/Vehicles/carDetailesModify.dart';
import 'package:cars_project/modules/Vehicles/vehicles.dart';
import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../layout/AppLayout.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../Home/home.dart';

class CarDetailesScreen extends StatefulWidget {
  const CarDetailesScreen({
    super.key,
    required this.carImage,
    required this.carNumber,
    required this.carPlateNumber,
    required this.plateImage,
    required this.forwardLicenseImage,
    required this.backwardLicenseImage,
    required this.carBrand,
    required this.carModel,
    required this.carDate,
  });
  final XFile? carImage;
  final String carNumber;
  final String carPlateNumber;
  final XFile? plateImage;
  final XFile? forwardLicenseImage;
  final XFile? backwardLicenseImage;
  final String carBrand;
  final String carModel;
  final String carDate;

  @override
  State<CarDetailesScreen> createState() => _CarDetailesScreenState();
}

class _CarDetailesScreenState extends State<CarDetailesScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formkey = GlobalKey<FormState>();
  var carNumberController = TextEditingController();
  var plateNumberController = TextEditingController();
  var plateController = TextEditingController();
  var forwardLicenseController = TextEditingController();
  var backwardLicenseController = TextEditingController();
  var carBrandController = TextEditingController();
  var carModelController = TextEditingController();
  var carDateController = TextEditingController();
  XFile? plateImage;
  XFile? forwardLicenseImage;
  XFile? backwardLicenseImage;
  XFile? carImage;

  Future<void> loadAssetAsXFile() async {
    final byteData = await rootBundle.load('assets/images/drivers-licence.png');

    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/backward_license_sample.png');

    await file.writeAsBytes(byteData.buffer.asUint8List());

    backwardLicenseImage = XFile(file.path);
  }
  Future<void> loadAsset2AsXFile() async {
    final byteData = await rootBundle.load('assets/images/car.png');
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/car_image.png');
    await file.writeAsBytes(byteData.buffer.asUint8List());

    setState(() {
      carImage = XFile(file.path);
    });
  }


  @override
  void initState() {
    super.initState();
    loadAssetAsXFile();
    loadAsset2AsXFile();
    carNumberController.text = widget.carNumber;
    plateNumberController.text = widget.carPlateNumber;
    carBrandController.text = widget.carBrand;
    carModelController.text = widget.carModel;
    carDateController.text = widget.carDate;
  }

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
                          'بيانات السيارة',
                          style: StyleManager.primeStyle.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 15),
                        Container(
                          height: screenHeight * 0.2,
                          width: screenHeight * 0.2,
                          decoration: BoxDecoration(
                            color: ColorManager.secColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child:
                          carImage != null && carImage!.path.isNotEmpty
                              ? Padding(
                            padding: const EdgeInsets.all(6),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                File(carImage!.path),
                                fit: BoxFit.contain,
                              ),
                            ),
                          )
                              : Padding(
                            padding: const EdgeInsets.all(16),
                            child: SvgPicture.asset(
                              'assets/icons/uploaded.svg',
                              height: 50,
                              width: 50,
                            ),
                          )

                        ),
                        SizedBox(height: 20),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: carNumberController,
                            textAlign: TextAlign.center,
                            hintText: '',
                            headText: 'رقم الشاسيه',
                            fontFamily: 'Montserrat',
                            readOnly: true,
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل رقم الشاسيه';
                              }
                              if (value.length != 17) {
                                return 'رقم الشاسيه يجب أن يكون 17 حرفًا';
                              }
                              if (!RegExp(
                                r'^[A-HJ-NPR-Z0-9]+$',
                              ).hasMatch(value.toUpperCase())) {
                                return 'رقم الشاسيه يجب أن يحتوي على حروف وأرقام فقط بدون رموز';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: plateNumberController,
                            textAlign: TextAlign.center,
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
                              final regex = RegExp(
                                r'^[\u0621-\u064A]{3}\d{1,4}$',
                              );
                              if (!regex.hasMatch(cleaned)) {
                                return 'رقم اللوحة يجب أن يحتوي على 3 حروف عربية و1-4 أرقام (مثال: س م ن 1234)';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: plateController,
                            headText: 'صورة اللوحة',
                            hintText: 'تم رفع الصورة',
                            isClickable: true,
                            readOnly: true,
                            suffixIcon: InkWell(
                              onTap: () {
                                if (plateImage != null) {
                                  showDialog(
                                    context: context,
                                    builder:
                                        (context) => Dialog(
                                          backgroundColor: Colors.transparent,
                                          child: InteractiveViewer(
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Image.file(
                                                File(plateImage!.path),
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                        ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('لا توجد صورة لعرضها'),
                                    ),
                                  );
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: SvgPicture.asset(
                                    'assets/icons/uploaded.svg',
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
                        SizedBox(height: 10),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: forwardLicenseController,
                            headText: 'رخصة القيادة ( وجه )',
                            hintText: 'تم رفع الصورة',
                            isClickable: true,
                            readOnly: true,
                            suffixIcon: InkWell(
                              onTap: () {
                                if (forwardLicenseImage != null) {
                                  showDialog(
                                    context: context,
                                    builder:
                                        (context) => Dialog(
                                          backgroundColor: Colors.transparent,
                                          child: InteractiveViewer(
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Image.file(
                                                File(forwardLicenseImage!.path),
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                        ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('لا توجد صورة لعرضها'),
                                    ),
                                  );
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: SvgPicture.asset(
                                    'assets/icons/uploaded.svg',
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
                        SizedBox(height: 10),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: backwardLicenseController,
                            headText: 'رخصة القيادة ( ظهر )',
                            hintText: 'تم رفع الصورة',
                            isClickable: true,
                            readOnly: true,
                            suffixIcon: InkWell(
                              onTap: () {
                                if (backwardLicenseImage != null) {
                                  showDialog(
                                    context: context,
                                    builder:
                                        (context) => Dialog(
                                          backgroundColor: Colors.transparent,
                                          child: InteractiveViewer(
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Image.file(
                                                File(
                                                  backwardLicenseImage!.path,
                                                ),
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                        ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: ColorManager.primeColor,
                                      content: Text('لا توجد صورة لعرضها'),
                                    ),
                                  );
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: SvgPicture.asset(
                                    'assets/icons/uploaded.svg',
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
                        SizedBox(height: 10),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: carBrandController,
                            textAlign: TextAlign.center,
                            hintText: '',
                            headText: 'الماركة',
                            readOnly: true,
                            validator: (value) {},
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: carModelController,
                            textAlign: TextAlign.center,
                            hintText: '',
                            headText: 'الموديل',
                            readOnly: true,
                            validator: (value) {},
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          child: defaultFormField(
                            context: context,
                            controller: carDateController,
                            textAlign: TextAlign.center,
                            hintText: '',
                            headText: 'السنة',
                            fontFamily: 'GE',
                            readOnly: true,
                            validator: (value) {},
                          ),
                        ),
                        SizedBox(
                          height: 20,),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/paperClip.svg',
                              
                            ),
                            SizedBox(width: 5,),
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
                                'تاريخ الصيانة',
                                style: TextStyle(
                                  height: 1.05,
                                  fontSize: 20,
                                  color: Color(0xFF475569),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                          ],
                        ),
                        SizedBox(
                          height: 10,),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 0),
                                blurRadius: 4,
                                color: Colors.black12
                              )
                            ],
                            color: Colors.white,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 15,),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'الميكانيكي',
                                  style: StyleManager.primeStyle.copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'مدينة نصر - القاهرة',
                                  style: StyleManager.primeStyle.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10,),
                              Container(
                                width: double.infinity,
                                height: 1,
                                color: Color(0xFFE3E3E3),
                              ),
                              SizedBox(height: 10,),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'خدمة السيارة - البطاريات',
                                  style: StyleManager.primeStyle.copyWith(
                                    color: Color(0xFF475569),
                                  ),
                                ),
                              ),
                              SizedBox(height: 5,),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'شيفروليه',
                                  style: StyleManager.primeStyle.copyWith(
                                    color: Color(0xFF475569),
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'التاريخ :  20  ديسمبر  2024',
                                  style: StyleManager.primeStyle.copyWith(
                                    fontSize: 12,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'الوقت :  00 : 3 - 00 : 4 مساءً',
                                  style: StyleManager.primeStyle.copyWith(
                                    fontSize: 12,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20,),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'ملاحظات',
                                  style: StyleManager.primeStyle.copyWith(
                                    color: Color(0xFF475569)
                                  ),
                                ),
                              ),
                              SizedBox(height: 5,),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Container(
                                  padding: EdgeInsets.all(16),
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                          offset: Offset(0, 0),
                                          blurRadius: 4,
                                          color: Colors.black12
                                      )
                                    ],
                                    color: Colors.white,
                                  ),
                                  child: Text(
                                    'البطارية تواجه مشكلة تفريغ الشحن بسرعة دون استخدام أي أجهزة كهربائية في السيارة، مما يؤدي إلى صعوبة في تشغيل المحرك بعد التوقف لفترات قصيرة. ',
                                    style: StyleManager.primeStyle.copyWith(
                                      fontSize: 12,
                                      height: 1.8,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 15,),
                            ],
                          ),
                        ),
                        SizedBox(height: 30),
                        Container(
                          child: loginButton(
                            onTap: () {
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
                                  pageBuilder: (context, animation, secondaryAnimation) => CarDetailesModifyScreen(
                                    carNumber: widget.carNumber,
                                    carPlateNumber: widget.carPlateNumber,
                                    carBrand: widget.carBrand,
                                    carModel: widget.carModel,
                                    carDate: widget.carDate,
                                  ),
                                ),
                              );
                            },
                            bgColor: ColorManager.primeColor,
                            radiusColor: ColorManager.primeColor,
                            textButton: 'تعديل',
                            textColor: Colors.white,
                          ),
                        ),
                        SizedBox(height: 20),
                        Container(
                          child: loginButton(
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AppLayout(),
                                ),
                                    (route) => false,
                              );
                            },
                            boxShadow: [
                              BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 0)
                            )],
                            bgColor: Colors.white,
                            radiusColor: Colors.white,
                            textButton: 'رجوع',
                            textColor: Color(0xFF475569),
                          ),
                        ),
                        SizedBox(height: 20),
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
