import 'package:cars_project/layout/AdminAppLayout.dart';
import 'package:cars_project/modules/Login/ForgotPassword.dart';
import 'package:cars_project/modules/Login/Register.dart';
import 'package:cars_project/modules/onBoardina/boardina_screen.dart';
import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/cubit/cubit.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../layout/AppLayout.dart';
import '../../shared/cubit/states.dart';
import '../../shared/network/local/cashHelper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final emailFieldKey = GlobalKey<FormFieldState>();
  final passwordFieldKey = GlobalKey<FormFieldState>();
  bool isWriting = false;
  bool isWriting2 = false;
  bool isPasswordVisible = false;
  var formkey = GlobalKey<FormState>();
  var scafoldkey = GlobalKey<ScaffoldState>();
  bool isLoading = false;
  bool isChecked = false;
  @override
  void initState() {
    super.initState();
    emailController.addListener(() {
      setState(() {
        isWriting = emailController.text.isNotEmpty;
      });
    });
    passwordController.addListener(() {
      setState(() {
        isWriting2 = passwordController.text.isNotEmpty;
      });
    });
    bool rememberMe = CacheHelper.getBool(key: "rememberMe"); // هنا استخدم getBool بدل getData
    if (rememberMe) {
      setState(() {
        isChecked = true;

      });
    }
   }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
                          SizedBox(height: screenHeight * 0.15),
                          Text(
                            'دخول',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 28,
                              color: ColorManager.primeColor,
                            ),
                          ),
                          SizedBox(height: 30),
                          customFormField(
                            context: context,
                            formFieldKey: emailFieldKey,
                            headText: 'البريد الإلكتروني',
                            controller: emailController,
                            isPassword: false,
                            keyboardType: TextInputType.emailAddress,
                            hintText: 'ادخل بريدك الإلكتروني',
                            onChanged: (value) {
                              context.read<AppCubit>().clearEmailError();
                            },
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل البريد الإلكتروني';
                              }
                              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                                return 'من فضلك ادخل ايميل صحيح';
                              }
                              final cubit = context.read<AppCubit>();
                              if (cubit.emailErrorMessage != null) {
                                return cubit.emailErrorMessage;
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 16),
                          defaultFormField(
                            context: context,
                            formFieldKey: passwordFieldKey,
                            controller: passwordController,
                            hintText: 'كلمة المرور',
                            headText: 'ادخل كلمة المرور',
                            isObscureText: !isPasswordVisible,
                            isPasswordField: true,
                            suffixIcon: IconButton(
                              icon: Icon(
                                isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                color: Color(0xFFC2C9D4),
                              ),
                              onPressed: () {
                                setState(() {
                                  isPasswordVisible = !isPasswordVisible;
                                });
                              },
                            ),
                            onChanged:(value) {
                              context.read<AppCubit>().clearPasswordError();
                            },
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك ادخل كلمة المرور';
                              }
                              final cubit = context.read<AppCubit>();
                              if (cubit.passwordErrorMessage != null) {
                                return cubit.passwordErrorMessage;
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 5),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.only(bottom: 1),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Color(0xFF475569),
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  child: InkWell(
                                    onTap: () {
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
                                          pageBuilder: (context, animation, secondaryAnimation) => ForgetPassword(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      'نسيت كلمة المرور؟',
                                      style: StyleManager.primeStyle.copyWith(
                                        color: Color(0xFF475569),
                                        fontSize: 12,
                                        decoration: TextDecoration.none,
                                        height: 0.8,
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    setState(() {
                                      isChecked = !isChecked;
                                    });
                                    await CacheHelper.saveBool(key: "rememberMe", value: isChecked);
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        'تذكرني',
                                        style: StyleManager.primeStyle.copyWith(
                                          color: Color(0xFF475569),
                                          fontSize: 12,
                                        ),
                                      ),
                                      Checkbox(
                                        value: isChecked,
                                        activeColor: Color(0xFF475569),
                                        visualDensity: VisualDensity(horizontal: -4),
                                        side: BorderSide(
                                          color: Color(0xFF475569),
                                          width: 2,
                                        ),
                                        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                                          if (states.contains(WidgetState.selected)) {
                                            return ColorManager.primeColor;
                                          }
                                          return Colors.white;
                                        }),
                                        onChanged: (newValue) {
                                          setState(() {
                                            isChecked = newValue!;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
                        BlocConsumer<AppCubit, AppStates>(
                          listener: (context, state) {
                            if (state is LoginSuccess) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                PageRouteBuilder(
                                  transitionDuration: const Duration(milliseconds: 300),
                                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                    return FadeTransition(
                                      opacity: CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOut,
                                      ),
                                      child: child,
                                    );
                                  },
                                  pageBuilder: (context, animation, secondaryAnimation) => const AppLayout(),
                                ),
                                    (route) => false,
                              );
                            } else if (state is LoginError) {
                              formkey.currentState?.validate();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.error)),
                              );
                              print(context.read<AppCubit>().passwordErrorMessage);
                              print(context.read<AppCubit>().emailErrorMessage);
                            }
                          },
                          builder: (context, state) {
                            return loginButton(
                              onTap: () {
                                if (formkey.currentState?.validate() ?? false) {
                                  context.read<AppCubit>().userLogin(
                                    email: emailController.text,
                                    password: passwordController.text,
                                    rememberMe: isChecked,
                                  );

                                }
                              },
                              bgColor: ColorManager.primeColor,
                              radiusColor: Colors.transparent,
                              textButton: 'تسجيل الدخول',
                              textColor: Colors.white,
                              isLoading: state is LoginLoading,
                            );
                          },
                        ),

                        SizedBox(height: 20),
                          loginButton(
                            onTap: () {
                                Navigator.pushAndRemoveUntil(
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
                                    pageBuilder: (context, animation, secondaryAnimation) => const AdminAppLayout(),
                                  ),
                                      (route) => false, // يمسح كل الراوتس السابقة
                                );
                              },

                            bgColor: Colors.red,
                            radiusColor: Colors.transparent,
                            textButton: 'تسجيل الدخول كأدمن',
                            textColor: Colors.white,
                          ),
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => RegisterScreen()));
                            },
                            child: Text(
                              'ليس لديك حساب ؟',
                              style: StyleManager.primeStyle.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          Spacer(),
                          // Text(
                          //   'أو قم بالتسجيل',
                          //   style: StyleManager.primeStyle.copyWith(color: Color(0xFF475569)),
                          // ),
                          // SizedBox(height: 10),
                          // googleLoginButton(
                          //   onTap: () {},
                          //   bgColor: Colors.white,
                          //   radiusColor: Color(0xFFE2E8F0),
                          //   textButton: Row(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       Text('دخول باستخدام جوجل', style: StyleManager.primeStyle),
                          //       SizedBox(width: 10),
                          //       SvgPicture.asset(
                          //         'assets/icons/google_icon.svg',
                          //         height: 24,
                          //         width: 24,
                          //       ),
                          //     ],
                          //   ),
                          //   widthBoarder: 2,
                          // ),
                          SizedBox(height: 40),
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
