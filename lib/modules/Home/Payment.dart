import 'package:cars_project/modules/Home/Booking_Done.dart';
import 'package:cars_project/shared/components/components.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../../shared/styles/styles.dart';

enum PaymentMethod { eWallet, card, cashOnDelivery }

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  PaymentMethod _selectedMethod = PaymentMethod.cashOnDelivery;

  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          key: scaffoldKey,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'الدفع',
                          style: StyleManager.primeStyle.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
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
                  paymentRow('رسوم الخدمة', '2,499 جنيهًا'),
                  SizedBox(height: 15),
                  paymentRow('قيمة الضريبة', '100 جنيهًا'),
                  SizedBox(height: 15),
                  Divider(color: Color(0xFFC3C3C3)),
                  SizedBox(height: 15),
                  paymentRow('المبلغ المستحق', '2,599 جنيهًا', isTotal: true),
                  SizedBox(height: 15),
                  Divider(color: Color(0xFFC3C3C3)),
                  SizedBox(height: 25),
                  Row(
                    children: [
                      Text(
                        'طريقة الدفع',
                        style: StyleManager.primeStyle.copyWith(
                          color: Color(0xFF474747),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  buildPaymentOption(
                    label: 'الدفع عن طريق المحافظ الإلكترونية',
                    iconPath: 'assets/icons/eWallet.svg',
                    value: PaymentMethod.eWallet,
                  ),
                  buildPaymentOption(
                    label: 'الدفع عن طريق بطاقة الخصم/الائتمان',
                    iconPath: 'assets/icons/visa.svg',
                    width: 25,
                    height: 18,
                    value: PaymentMethod.card,
                  ),
                  buildPaymentOption(
                    label: 'دفع كاش بعد الخدمة',
                    iconPath: 'assets/icons/cash.svg',
                    value: PaymentMethod.cashOnDelivery,
                  ),
                  Expanded(child: Container()),
                  loginButton(
                    onTap: (){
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
                          pageBuilder: (context, animation, secondaryAnimation) => BookingDoneScreen(),
                        ),
                      );
                    },
                    bgColor: ColorManager.primeColor,
                    radiusColor: ColorManager.primeColor,
                    textButton: 'دفع',
                    textColor: Colors.white,
                  ),
                  SizedBox(height: 20,)
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget paymentRow(String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Text(
            title,
            style: StyleManager.primeStyle.copyWith(
              fontSize: isTotal ? 18 : 14,
              color: Color(0xFF475569),
            ),
          ),
          Expanded(child: Container()),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPaymentOption({
    required String label,
    required String iconPath,
    required PaymentMethod value,
    double height = 24,
    double width = 24,
  }) {
    final isSelected = _selectedMethod == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMethod = value;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        margin: EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          // border: Border.all(
          //   color: isSelected ? Color(0xFF2563EB) : Color(0xFFE2E8F0),
          //   width: 1,
          // ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              blurRadius: 4,
              spreadRadius: 0,
              offset: Offset(0, 0),
              color: Colors.black12,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected ? ColorManager.primeColor : Color(0xFfC5C3C3),
              size: 20,
            ),
            SizedBox(width: 8),
            SvgPicture.asset(iconPath, width: width, height: height),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                textAlign: TextAlign.right,
                style: StyleManager.primeStyle.copyWith(
                  fontSize: 12,
                  color: Color(0xFF475569),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
