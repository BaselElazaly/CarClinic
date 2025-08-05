import 'dart:io';

import 'package:buildcondition/buildcondition.dart';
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

class AddBrandScreen extends StatefulWidget {
  const AddBrandScreen({super.key});

  @override
  State<AddBrandScreen> createState() => _AddBrandScreenState();
}

class _AddBrandScreenState extends State<AddBrandScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formkey = GlobalKey<FormState>();
  var brandNameController = TextEditingController();
  //var modelYearController = TextEditingController();
  List<TextEditingController> modelYearControllers = [TextEditingController()];
  int modelsNumber = 1;
  XFile? brandImage;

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
                                Navigator.pop(context);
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
                          'إضافة ماركة جديدة',
                          style: StyleManager.primeStyle.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 15),
                        InkWell(
                          onTap: () async {
                            final ImagePicker picker = ImagePicker();
                            final XFile? picked = await picker.pickImage(
                              source: ImageSource.gallery,
                            );
                            if (picked != null) {
                              brandImage = picked;
                              setState(
                                () {},
                              ); // علشان يعيد بناء الواجهة ويعرض الصورة
                            }
                          },
                          child: Container(
                            height: screenHeight * 0.2,
                            width: screenHeight * 0.2,
                            decoration: BoxDecoration(
                              color: ColorManager.secColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child:
                                brandImage == null
                                    ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/upload.svg',
                                          height: 67,
                                          width: 67,
                                        ),
                                        Text(
                                          'رفع الصورة',
                                          style: StyleManager.primeStyle
                                              .copyWith(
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
                                          File(brandImage!.path),
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: double.infinity,
                                        ),
                                      ),
                                    ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Container(
                          child: customFormField(
                            context: context,
                            controller: brandNameController,
                            hintText: '',
                            headText: 'اسم الماركة',
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل اسم الماركة';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'الموديل',
                                style: StyleManager.primeStyle.copyWith(
                                    fontSize: 16
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5,),
                        BuildCondition(
                          condition: true,
                          builder:
                              (context) => ListView.separated(
                                clipBehavior: Clip.none,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                physics: BouncingScrollPhysics(),
                                itemBuilder: (context, index) => Container(
                                  child: customFormField(
                                    context: context,
                                    controller: modelYearControllers[index],
                                    isHeadText: false,
                                    headText: '',
                                    hintText: 'الموديل / السنة',
                                    keyboardType: TextInputType.url,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'من فضلك أدخل الموديل والسنة';
                                      }
                                      if (!value.contains('/')) {
                                        return ' من فضلك أدخل الشكل الصحيح: الموديل / السنة  \n مثال: Toyota Corolla / 2019 ';
                                      }
                                      final parts = value.split('/');
                                      if (parts.length != 2 || parts[1].trim().length != 4) {
                                        return 'تأكد من كتابة السنة بشكل صحيح';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                separatorBuilder: (context, index) => SizedBox(height: 10),
                                itemCount: modelsNumber,
                              ),
                          fallback:
                              (context) => Center(
                                child: CircularProgressIndicator(
                                  color: ColorManager.primeColor,
                                ),
                              ),
                        ),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            InkWell(
                              onTap: (){
                                setState(() {
                                  modelYearControllers.add(TextEditingController());
                                  modelsNumber += 1;
                                });
                              },
                              child: Container(
                                child: Expanded(
                                  child: Text(
                                    '  اضافة موديل',
                                    style: StyleManager.primeStyle.copyWith(
                                      fontSize: 12
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Container(
                          child: loginButton(
                            onTap: () {
                              if (formkey.currentState?.validate() ?? false) {
                                Navigator.pop(context);
                              }
                            },
                            bgColor: ColorManager.primeColor,
                            radiusColor: ColorManager.primeColor,
                            textButton: 'إضافة',
                            textColor: Colors.white,
                          ),
                        ),
                        SizedBox(height: 30),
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
