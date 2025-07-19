import 'package:flutter/material.dart';

import '../../shared/components/components.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import 'login.dart';

class CreatePassword extends StatefulWidget {
  const CreatePassword({super.key});

  @override
  State<CreatePassword> createState() => _CreatePasswordState();
}

class _CreatePasswordState extends State<CreatePassword> {
  var passwordController = TextEditingController();
  var password2Controller = TextEditingController();
  final passwordFieldKey = GlobalKey<FormFieldState>();
  final passwordFieldKey2 = GlobalKey<FormFieldState>();
  var formkey = GlobalKey<FormState>();
  bool isPasswordVisible = false;


  @override
  void initState() {
    super.initState();
  }
  @override
  void dispose() {
    passwordController.dispose();
    password2Controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    bool isLoading = false;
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
                            'إنشاء كلمة مرور جديدة',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 28,
                              color: ColorManager.primeColor,
                            ),
                          ),
                          SizedBox(height: 30,),
                          Text(
                            'يرجى إدخال كلمة المرور الجديدة وتأكيدها.',
                            textAlign: TextAlign.center,
                            style: StyleManager.primeStyle.copyWith(
                              color: Color(0xFF475569),

                            ),
                          ),
                          SizedBox(height: 30,),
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
                          Expanded(child: SizedBox()),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 60),
                            child: loginButton(
                              onTap: () {
                                if (formkey.currentState?.validate() ?? false) {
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
                                      pageBuilder: (context, animation, secondaryAnimation) => LoginScreen(),
                                    ),
                                  );
                                }
                              },
                              bgColor: ColorManager.primeColor,
                              radiusColor: Colors.transparent,
                              textButton: 'إعادة تعيين كلمة المرور',
                              textColor: Colors.white,
                            ),
                          ),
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
  }
}
