import 'dart:io';

import 'package:cars_project/layout/AdminAppLayout.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../../shared/components/components.dart';
import '../../../shared/cubit/cubit.dart';
import '../../../shared/styles/colors.dart';
import '../../../shared/styles/styles.dart';

class CenterAdminDetailes extends StatefulWidget {
  const CenterAdminDetailes({super.key, required this.imgPath, required this.name, required this.phoneNumber, required this.governorate, required this.district, required this.address});
  final String imgPath;
  final String name;
  final String phoneNumber;
  final String governorate;
  final String district;
  final String address;


  @override
  State<CenterAdminDetailes> createState() => _CenterAdminDetailesState();
}

class _CenterAdminDetailesState extends State<CenterAdminDetailes> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formkey = GlobalKey<FormState>();
  XFile? carImage;
  List<TextEditingController> formFieldControllers = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  List<String> formFieldTexts = ['اسم المركز','رقم التواصل','المحافظة','المنطقة','العنوان'];
  Future<void> loadAsset2AsXFile() async {
    final byteData = await rootBundle.load('assets/images/testServices.png');
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/testServices.png');
    await file.writeAsBytes(byteData.buffer.asUint8List());

    setState(() {
      carImage = XFile(file.path);
    });
  }

  @override
  void initState() {
    super.initState();
    loadAsset2AsXFile();
    List<String> firstFormFieldTexts = [
      widget.name,
      widget.phoneNumber,
      widget.governorate,
      widget.district,
      widget.address,
    ];
    for(int i=0; i<5; i++){
      formFieldControllers[i].text = firstFormFieldTexts[i];
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    var cubit = AppCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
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
                                builder: (context) => AdminAppLayout(),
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
                      'بيانات المركز',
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
                    ListView.separated(
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      physics: BouncingScrollPhysics(),
                        itemBuilder: (context, index) => Container(
                          child: defaultFormField(
                            context: context,
                            controller: formFieldControllers[index],
                            textAlign: TextAlign.center,
                            hintText: '',
                            headText: formFieldTexts[index],
                            fontFamily: 'GE',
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
                        separatorBuilder: (context, index) => SizedBox(height: 10,),
                        itemCount: 5
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                loginButton(
                  onTap: () {
                    cubit.toggleButtonState();
                  },
                  bgColor: cubit.isButtonOff
                  ? Color(0xFFD12E34)
                  : Color(0xFF11AD34),
                  radiusColor: Colors.transparent,
                  textButton: cubit.isButtonOff
                  ? 'إيقاف'
                  : 'تفعيل',
                  textColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
