import 'dart:async';

import 'package:cars_project/modules/Login/CreatePassword.dart';
import 'package:cars_project/modules/onBoardina/boardina_screen.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/components/components.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../../shared/styles/colors.dart';
import 'login.dart';

class VerificationScreen extends StatefulWidget {
  final String emailText;
  final bool isFromSignUp;


  const VerificationScreen({super.key, required this.emailText, required this.isFromSignUp});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  var codeController = TextEditingController();
  final FocusNode codeFocusNode = FocusNode();

  Timer? _timer;
  int _start = 60;
  bool _canResend = false;
  var formkey = GlobalKey<FormState>();


  void startTimer() {
    _canResend = false;
    _start = 60;
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_start == 0) {
          _canResend = true;
          timer.cancel();
        } else {
          _start--;
        }
      });
    });
  }


  @override
  void initState() {
    super.initState();
    startTimer();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(codeFocusNode);
    });
  }
  @override
  void dispose() {
    codeFocusNode.dispose();
    codeController.dispose();
    _timer?.cancel();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    var scafoldkey = GlobalKey<ScaffoldState>();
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
                                    pageBuilder: (context, animation, secondaryAnimation) => BoardinaScreen(),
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
                            'التحقق من الحساب',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 28,
                              color: ColorManager.primeColor,
                            ),
                          ),
                          SizedBox(height: 30,),
                          Align(
                            alignment: Alignment.center,
                            child: Directionality( // مهم علشان اللغة العربية
                              textDirection: TextDirection.rtl,
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'تم إرسال الكود إلى ',
                                      style: StyleManager.primeStyle.copyWith(
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                    TextSpan(
                                      text: widget.emailText,
                                      style: StyleManager.primeStyle.copyWith(
                                        color: Color(0xFF475569),
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Cairo'
                                      ),
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                                softWrap: true, // مهم عشان يلف الكلام
                              ),
                            ),
                          ),
                          Text(
                            'أدخل الرمز للتحقق من حسابك.',
                            style: StyleManager.primeStyle.copyWith(
                                color: Color(0xFF475569)
                            ),
                          ),
                          SizedBox(height: 30,),
                          customFormField(
                            context: context,
                            controller: codeController,
                            focusNode: codeFocusNode,
                            hintText: 'رمز مكون من 4 أرقام',
                            headText: 'ادخل الكود',
                            keyboardType: TextInputType.number,
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return 'من فضلك أدخل الكود';
                              }
                              final isNumeric = RegExp(r'^[0-9]+$');
                              if (!isNumeric.hasMatch(value)) {
                                return 'الكود يجب أن يحتوي على أرقام فقط';
                              }
                              if (value.length != 4) {
                                return 'الكود يجب أن يحتوي علي 4 ارقام فقط';
                              }
                              final errorFromServer = context.read<AppCubit>().serverErrorMessage;
                              if (errorFromServer != null) {
                                return errorFromServer;
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 45,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'لم تستلم الرمز؟   ',
                                style: StyleManager.primeStyle.copyWith(
                                    color: Color(0xFF475569),
                                    fontSize: 14,
                                    fontFamily: 'GE'
                                ),
                              ),
                              InkWell(
                                onTap: _canResend
                                    ? () {
                                  AppCubit.get(context).resentCode(
                                    email: widget.emailText.trim(),
                                  );
                                  startTimer();
                                }
                                    : null,
                                child: Text(
                                  'إعادة إرسال الرمز',
                                  style: TextStyle(
                                    color: _canResend ? Color(0xFF1E293B) : Color(0xFF94A3B8),
                                    fontWeight: _canResend ? FontWeight.bold : FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              )

                            ],
                          ),
                          SizedBox(height: 5),
                          Text(
                            'إعادة إرسال الكود في 00:${_start.toString().padLeft(2, '0')}',
                            style: TextStyle(
                              color: Color(0xFF475569),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          Expanded(child: SizedBox()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 60),
                        child: BlocConsumer<AppCubit, AppStates>(
                          listener: (context, state) {
                            if (state is ConfirmEmailSuccessState) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("تم التحقق بنجاح "),
                                  backgroundColor: Colors.green,
                                  duration: Duration(seconds: 1), // مدة عرض الرسالة
                                ),
                              );
                              Future.delayed(Duration(seconds: 1), (){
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
                                    pageBuilder: (context, animation, secondaryAnimation) =>
                                    widget.isFromSignUp ? LoginScreen() : CreatePassword(),
                                  ),
                                );
                              });
                            } else if (state is ConfirmEmailErrorState) {
                              // هنا تعرض رسالة الخطأ
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.error)),
                              );
                            }
                          },
                          builder: (context, state) {
                            return loginButton(
                              onTap: () {
                                if (formkey.currentState?.validate() ?? false) {
                                  AppCubit.get(context).confirmEmailByCode(
                                    email: widget.emailText.trim(),
                                    code: codeController.text.trim(),
                                  );
                                }
                              },
                              bgColor: ColorManager.primeColor,
                              radiusColor: Colors.transparent,
                              textButton: state is ConfirmEmailLoadingState
                                  ? 'جار التحقق...'
                                  : 'التحقق',
                              textColor: Colors.white,
                            );
                          },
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


