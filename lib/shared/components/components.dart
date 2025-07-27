import 'package:buildcondition/buildcondition.dart';
import 'package:cars_project/modules/Home/Center_detailes.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';

import 'package:flutter_svg/svg.dart';

import '../../models/services_data.dart';
import '../../modules/Services/service_detail.dart';
import '../cubit/cubit.dart';

class EnglishDigitsOnlyFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    final english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];

    String newText = newValue.text;
    for (int i = 0; i < arabic.length; i++) {
      newText = newText.replaceAll(arabic[i], english[i]);
    }

    return newValue.copyWith(text: newText, selection: newValue.selection);
  }
}

Widget loginButton({
  required Function()? onTap,
  required Color? bgColor,
  required Color radiusColor,
  required String textButton,
  required Color textColor,
  double widthBoarder = 1,
}) => Material(
  color: Colors.transparent,
  child: InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Container(
      width: double.infinity,
      height: 44,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: radiusColor, width: widthBoarder),
      ),
      child: Center(
        child: Text(
          textButton,
          style: StyleManager.primeStyle.copyWith(color: textColor),
        ),
      ),
    ),
  ),
);

Widget googleLoginButton({
  required Function()? onTap,
  required Color? bgColor,
  required Color radiusColor,
  required Widget textButton,
  double widthBoarder = 1,
}) => Material(
  color: Colors.transparent,
  child: InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Container(
      width: double.infinity,
      height: 44,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: radiusColor, width: widthBoarder),
      ),
      child: Center(child: textButton),
    ),
  ),
);

Widget defaultFormField({
  required BuildContext context,
  required TextEditingController controller,
  required String? hintText,
  required String headText,
  required String? Function(String?)? validator,
  Key? formFieldKey,
  TextInputType? keyboardType,
  Function(String)? onSubmit,
  Function(String)? onChanged,
  Function()? onTap,
  bool isPassword = false,
  bool isClickable = true,
  bool isObscureText = false,
  bool isPasswordField = false,
  bool isContactField = false,
  FocusNode? focusNode,

  Widget? suffixIcon,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Directionality(
        textDirection: TextDirection.rtl,
        child: Row(children: [Text(headText, style: StyleManager.primeStyle)]),
      ),
      SizedBox(height: 5),
      Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: ColorManager.primeColor,
            selectionColor: ColorManager.primeColor.withOpacity(0.3),
            selectionHandleColor: ColorManager.primeColor,
          ),
        ),
        child: FormField<String>(
          key: formFieldKey,
          validator: validator,
          autovalidateMode: AutovalidateMode.disabled,
          builder: (FormFieldState<String> field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x669A9A9A),
                        blurRadius: 4,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: TextFormField(
                      controller: controller,
                      focusNode: focusNode,
                      inputFormatters: [EnglishDigitsOnlyFormatter()],
                      obscureText: isObscureText,
                      keyboardType: keyboardType,
                      onFieldSubmitted: onSubmit,
                      enabled: isClickable,
                      onChanged: (value) {
                        field.didChange(value);
                        onChanged?.call(value);
                      },
                      onTap: onTap,
                      textDirection: TextDirection.ltr,
                      textAlign: TextAlign.right,
                      cursorColor: ColorManager.primeColor,
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        fontFamily: 'Cairo',
                      ),
                      decoration: InputDecoration(
                        hintText: hintText,
                        hintStyle: TextStyle(
                          color: Color(0xFFC2C9D4),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                        suffixIcon: suffixIcon,
                      ),
                    ),
                  ),
                ),
                if (field.hasError)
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
                              field.errorText ?? '',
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
      ),
    ],
  );
}

Widget customFormField({
  required BuildContext context,
  required TextEditingController controller,
  required String? hintText,
  required String headText,
  required String? Function(String?)? validator,
  Key? formFieldKey,
  TextInputType? keyboardType,
  Function(String)? onSubmit,
  Function(String)? onChanged,
  Function()? onTap,
  bool isPassword = false,
  bool isClickable = true,
  bool isObscureText = false,
  bool isPasswordField = false,
  bool isContactField = false,
  FocusNode? focusNode,

  Widget? suffixIcon,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Directionality(
        textDirection: TextDirection.rtl,
        child: Row(children: [Text(headText, style: StyleManager.primeStyle)]),
      ),
      SizedBox(height: 5),
      Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: ColorManager.primeColor,
            selectionColor: ColorManager.primeColor.withOpacity(0.3),
            selectionHandleColor: ColorManager.primeColor,
          ),
        ),
        child: FormField<String>(
          key: formFieldKey,
          validator: validator,
          autovalidateMode: AutovalidateMode.disabled,
          builder: (FormFieldState<String> field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x669A9A9A),
                        blurRadius: 4,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: TextFormField(
                      controller: controller,
                      focusNode: focusNode,
                      inputFormatters: [EnglishDigitsOnlyFormatter()],
                      obscureText: isObscureText,
                      keyboardType: keyboardType,
                      onFieldSubmitted: onSubmit,
                      enabled: isClickable,
                      onChanged: (value) {
                        field.didChange(value);
                        onChanged?.call(value);
                      },
                      onTap: onTap,
                      textDirection: TextDirection.ltr,
                      textAlign:
                          controller.text == ""
                              ? TextAlign.right
                              : TextAlign.left,
                      cursorColor: ColorManager.primeColor,
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        fontFamily: 'Cairo',
                      ),
                      decoration: InputDecoration(
                        hintText: hintText,
                        hintStyle: TextStyle(
                          color: Color(0xFFC2C9D4),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                        suffixIcon: suffixIcon,
                      ),
                    ),
                  ),
                ),
                if (field.hasError)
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
                              field.errorText ?? '',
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
      ),
    ],
  );
}

Widget defaultDropdownField({
  required BuildContext context,
  required String? selectedValue,
  required List<String> items,
  required String headText,
  required String? Function(String?)? validator,
  required void Function(String?) onChanged,
  required bool isHeadText,
  String hintText = '',
  Color hintTextColor = ColorManager.primeColor,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (isHeadText)
        Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [Text(headText, style: StyleManager.primeStyle)],
          ),
        ),
      if (isHeadText) const SizedBox(height: 5),
      FormField<String>(
        initialValue: selectedValue,
        validator: validator,
        builder: (FormFieldState<String> field) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x669A9A9A),
                      blurRadius: 4,
                      offset: Offset(0, 0),
                    ),
                  ],
                ),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: items.contains(field.value) ? field.value : null,
                      isExpanded: true,
                      hint: Text(
                        hintText,
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 12,
                          color: hintTextColor,
                          fontFamily: 'GE'
                        ),
                      ),
                      icon: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Icon(
                          Icons.keyboard_arrow_down,
                          color: Color(0xFF475569),
                        ),
                      ),
                      dropdownColor: Colors.white,
                      style: StyleManager.primeStyle.copyWith(fontSize: 14),
                      onChanged: (val) {
                        field.didChange(val);
                        onChanged(val);
                      },
                      items:
                          items.map((item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Text(
                                  item,
                                  style: StyleManager.primeStyle.copyWith(
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                      menuMaxHeight: 200,
                    ),
                  ),
                ),
              ),

              if (field.hasError)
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
                            field.errorText ?? '',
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
    ],
  );
}

Widget serviceCenterCard({
  required String name,
  required String address,
  required double rating,
  required int reviewCount,
  required String serviceType,
  required String imagePath,
  Function()? onTap,
  Color backgroundColor = const Color(0xFFC2C9D4),
  double borderRadius = 12,
  Color shadowColor = Colors.black12,
  required BuildContext context,
}) => Material(
  color: Colors.transparent,
  child: InkWell(
      onTap: () {
        Navigator.of(context, rootNavigator: true).push(
          MaterialPageRoute(
            builder: (context) => CenterDetailesScreen(
              name: name,
              address: address,
              imagePath: imagePath,
              rating: rating,
              reviewCount: reviewCount,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(borderRadius),
    child: Container(
      height: MediaQuery.of(context).size.height * 0.17,
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            // Right side - Image/Logo
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                  topLeft: Radius.circular(0),
                  bottomLeft: Radius.circular(0),
                ),
                child: Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    image: DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: 16),

            // Left side - Text content
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Name
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: ColorManager.primeColor,
                    ),
                  ),
                  SizedBox(height: 5),

                  // Address
                  Text(address, style: StyleManager.primeStyle),
                  SizedBox(height: 8),

                  // Rating with stars
                  Row(
                    children: [
                      ...List.generate(5, (index) {
                        if (index < rating.floor()) {
                          return Icon(
                            Icons.star,
                            color: Colors.orange,
                            size: 16,
                          );
                        } else if (index < rating) {
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(Icons.star, color: Colors.white, size: 12),
                              Icon(
                                Icons.star_half,
                                color: Colors.orange,
                                size: 16,
                              ),
                            ],
                          );
                        } else {
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(Icons.star, color: Colors.white, size: 12),
                              Icon(
                                Icons.star_border,
                                color: Colors.orange,
                                size: 16,
                              ),
                            ],
                          );
                        }
                      }),
                      SizedBox(width: 5),
                      Text(
                        '$rating  ',
                        style: StyleManager.primeStyle.copyWith(fontSize: 12),
                      ),
                      Text(
                        '(+$reviewCount)',
                        style: StyleManager.primeStyle.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  // Service type button
                  Padding(
                    padding: const EdgeInsets.only(left: 35, bottom: 8),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF64748B),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          serviceType,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  ),
);

Widget serviceCenterBuilder() => BuildCondition(
  condition: true,
  builder:
      (context) => ListView.separated(
        clipBehavior: Clip.none,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: BouncingScrollPhysics(),
        itemBuilder:
            (context, index) => serviceCenterCard(
              context: context,
              name: 'الميكانيكي',
              address: 'مدينة نصر - القاهرة',
              rating: 4.5,
              imagePath: 'assets/images/testServices.png',
              reviewCount: 100,
              serviceType: 'مركز خدمة',
            ),
        separatorBuilder: (context, index) => SizedBox(height: 10),
        itemCount: 3,
      ),
  fallback:
      (context) => Center(
        child: CircularProgressIndicator(color: ColorManager.primeColor),
      ),
);

Widget serviceCard({
  required String iconPath,
  required String title,
  required VoidCallback onTap,
}) => GestureDetector(
  onTap: onTap,
  child: Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Color(0xFF878787).withOpacity(0.25),
          spreadRadius: 0,
          blurRadius: 4,
          offset: const Offset(0, 0),
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Container للايقونة مع خلفية دائرية - صغرنا الحجم
        Container(
          width: 40, // كان 70
          height: 40, // كان 70
          decoration: BoxDecoration(color: Colors.white),
          child: Center(
            child: SvgPicture.asset(
              iconPath,
              width: 24, // كان 32
              height: 24, // كان 32
              placeholderBuilder:
                  (BuildContext context) => Icon(
                    Icons.build,
                    size: 24,
                    color: Colors.grey[600],
                  ), // كان 35
            ),
          ),
        ),
        // النص - صغرنا الخط
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 9, // كان 10
              fontWeight: FontWeight.w500,
              color: Color(0xFF475569),
              height: 1.8, // كان 2
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  ),
);

Widget serviceCardBuilder(BuildContext context) => GridView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 4, // الأهم: غيرنا من 2 لـ 4
    crossAxisSpacing: 8, // قللنا المسافة من 15
    mainAxisSpacing: 8, // قللنا المسافة من 15
    childAspectRatio: 0.9, // عدلنا النسبة عشان تناسب الحجم الجديد
  ),
  itemCount: servicesData.length,
  itemBuilder: (context, index) {
    final service = servicesData[index];
    return serviceCard(
      iconPath: service['iconPath']!,
      title: service['title']!,
      onTap: () {
        AppCubit.get(context).changeNavBarIndex(1);
        AppCubit.get(context).navigatorKey.currentState?.push(
          MaterialPageRoute(
            builder:
                (context) =>
                    ServiceDetailScreen(serviceName: service['title']!),
          ),
        );
      },
    );
  },
);

Widget servicesList({required String serviceName, Function()? onTap}) =>
    InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF9A9A9A).withOpacity(0.25),
              spreadRadius: 0,
              blurRadius: 4,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(right: 20, left: 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  serviceName,
                  style: StyleManager.primeStyle.copyWith(fontSize: 12),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 24,
                color: ColorManager.primeColor,
              ),
            ],
          ),
        ),
      ),
    );

Widget servicesListBuilder() => BuildCondition(
  condition: true,
  builder:
      (context) => ListView.separated(
        clipBehavior: Clip.none,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return servicesList(
            serviceName: servicesListData[index],
            onTap: () {
              AppCubit.get(context).navigatorKey.currentState?.push(
                MaterialPageRoute(
                  builder:
                      (context) => ServiceDetailScreen(
                        serviceName: servicesListData[index],
                      ),
                ),
              );
            },
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: 10),
        itemCount: servicesListData.length,
      ),
  fallback:
      (context) => Center(
        child: CircularProgressIndicator(color: ColorManager.primeColor),
      ),
);

Widget buildCheckboxTile(
  String title,
  bool value,
  ValueChanged<bool?> onChanged,
) {
  return Container(
    margin: EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.right,
          ),
        ),
        SizedBox(width: 12),
        Transform.scale(
          scale: 1.1,
          child: Checkbox(
            value: value,
            checkColor: ColorManager.primeColor,
            visualDensity: VisualDensity(horizontal: -4),
            side: BorderSide(color: Colors.white, width: 1.5),
            fillColor: WidgetStateProperty.resolveWith<Color>((states) {
              if (states.contains(WidgetState.selected)) {
                return Colors.white;
              }
              return ColorManager.primeColor;
            }),
            onChanged: onChanged,
          ),
        ),
      ],
    ),
  );
}

Widget reviewCard({
  required String userName,
  required String reviewText,
  required double rating,
  Color? backgroundColor,
  Color? starColor,
  Color? textColor,
  double? borderRadius,
  EdgeInsets? padding,
  double? starSize,
  TextStyle? userNameStyle,
  TextStyle? reviewTextStyle,
}) => Container(
  padding: padding ?? const EdgeInsets.all(16.0),
  decoration: BoxDecoration(
    color: backgroundColor ?? Colors.grey[100],
    borderRadius: BorderRadius.circular(borderRadius ?? 12.0),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // الصف العلوي: النجوم والاسم
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // اسم المستخدم
          Text(
            userName,
            style:
                userNameStyle ??
                TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: textColor ?? Color(0xFF475569),
                ),
          ),
          // النجوم
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(5, (index) {
              return Icon(
                index < rating.floor()
                    ? Icons.star
                    : (index < rating && rating % 1 >= 0.5)
                    ? Icons.star_half
                    : Icons.star_border,
                color: starColor ?? Colors.orange,
                size: starSize ?? 16,
              );
            }),
          ),
        ],
      ),
      const SizedBox(height: 12),
      // نص التقييم
      Text(
        reviewText,
        style:
            reviewTextStyle ??
            TextStyle(
              fontSize: 10,
              color: textColor ?? Color(0xFF475569),
              height: 1.4,
            ),
        textAlign: TextAlign.right,
      ),
    ],
  ),
);

Widget reviewCardBuilder() => BuildCondition(
  condition: true,
  builder:
      (context) => ListView.separated(
        clipBehavior: Clip.none,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return reviewCard(
            userName: 'Gautaum Singh',
            reviewText: 'تعتبر الخدمة المقدمة خيارًا جيدًا للحفاظ على السيارة تحت السيطرة . أرشحه بشدة ',
            rating: 3.5,
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: 10),
        itemCount: 3,
      ),
  fallback:
      (context) => Center(
        child: CircularProgressIndicator(color: ColorManager.primeColor),
      ),
);

Widget fieldBuilder ({
  required String iconLocation,
  required String headerText,
  required Widget body,
  double? height
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Row(
      children: [
        SvgPicture.asset(
          iconLocation,
          width: 20,
          height: 20,
        ),
        Text(
          ' $headerText',
          style: StyleManager.primeStyle.copyWith(
            color: Color(0xFF475569),
          ),
        ),
      ],
    ),
    SizedBox(height: height ?? 0,),
    body,
    SizedBox(height: 20),
  ],
);

Widget serviceButton({
  required String title,
  required bool isSelected,
  required VoidCallback onTap,
  double height = 40,
  double width = double.infinity,
  EdgeInsets? margin,
  EdgeInsets? padding,
  String selectedIconPath = 'assets/icons/selectedCheck.svg',
  String unselectedIconPath = 'assets/icons/unSelectedCheck.svg',
  double? iconSize,
  Color? iconColor,
  Color? selectedColor,
  Color? unselectedColor,
  Color? selectedTextColor,
  Color? unselectedTextColor,
  double? fontSize,
  FontWeight? fontWeight,
  Duration? animationDuration,
}) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: animationDuration ?? const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      height: height,
      width: width,
     // margin: margin ?? const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      padding: padding ?? const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
      decoration: BoxDecoration(
        color: isSelected
            ? (selectedColor ??  ColorManager.primeColor) // رمادي
            : (unselectedColor ?? Colors.white), // أبيض
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF9A9A9A).withOpacity(0.25),
            blurRadius: 4,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          children: [
            // مربع التحديد
            AnimatedContainer(
              duration: animationDuration ?? const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                //color: isSelected ? Colors.white : Colors.transparent,
                // border: Border.all(
                //   color: isSelected ? Colors.transparent : const Color(0xFF6B7280),
                //   width: 2,
                // ),
                // borderRadius: BorderRadius.circular(4),
              ),
              child: isSelected && selectedIconPath != null
                  ? Padding(
                padding: const EdgeInsets.all(2),
                child: SvgPicture.asset(
                  selectedIconPath,
                  width: 18,
                  height: 18,
                ),
              )
                  : !isSelected && unselectedIconPath != null
                  ? Padding(
                padding: const EdgeInsets.all(2),
                child: SvgPicture.asset(
                  unselectedIconPath,
                  width: 18,
                  height: 18,
                ),
              )
                  : isSelected
                  ? const Icon(
                Icons.check,
                size: 16,
                color: Color(0xFF6B7280),
              )
                  : null,
            ),
            const Spacer(),
            // النص
            Text(
              title,
              style: TextStyle(
                fontSize: fontSize ?? 12,
                fontWeight: fontWeight ?? FontWeight.w500,
                color: isSelected
                    ? (selectedTextColor ?? Colors.white)
                    : (unselectedTextColor ??  ColorManager.primeColor),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}


