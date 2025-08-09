import 'package:buildcondition/buildcondition.dart';
import 'package:cars_project/layout/CenterAppLayout.dart';
import 'package:cars_project/modules/Center/centerOrderDetailes.dart';
import 'package:cars_project/modules/Home/Center_detailes.dart';
import 'package:cars_project/modules/Services/servicesScreen.dart';
import 'package:cars_project/modules/Vehicles/carDetailes.dart';
import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';

import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:time_picker_spinner/time_picker_spinner.dart';

import '../../models/services_data.dart';
import '../../modules/Admin/Centers/centerAdminDetailes.dart';
import '../../modules/Home/Booking.dart';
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
  bool isLoading = false,
  double widthBoarder = 1,
  List<BoxShadow>? boxShadow,
}) => Material(
  color: Colors.transparent,
  child: InkWell(
    onTap: isLoading ? null : onTap,
    borderRadius: BorderRadius.circular(8),
    child: isLoading
        ? CircularProgressIndicator(
          color: ColorManager.primeColor,
          backgroundColor: Colors.transparent,
          strokeWidth: 2,
        )
        : Container(
      width: double.infinity,
      height: 40,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: radiusColor, width: widthBoarder),
        boxShadow: boxShadow,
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
  bool readOnly = false,
  bool isHeadText = true,
  TextDirection textDirection = TextDirection.ltr,
  TextAlign textAlign = TextAlign.right,
  String fontFamily = 'Cairo',
  FocusNode? focusNode,

  Widget? suffixIcon,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if(isHeadText)
        Column(
          children: [
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(children: [Text(headText, style: StyleManager.primeStyle)]),
            ),
            SizedBox(height: 5),
          ],
        ),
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
                      readOnly: readOnly,
                      onFieldSubmitted: onSubmit,
                      enabled: isClickable,
                      onChanged: (value) {
                        field.didChange(value);
                        onChanged?.call(value);
                      },
                      onTap: onTap,
                      textDirection: textDirection,
                      textAlign: textAlign,
                      cursorColor: ColorManager.primeColor,
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        fontFamily: fontFamily,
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
  bool isHeadText = true,
  FocusNode? focusNode,

  Widget? suffixIcon,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if(isHeadText)
        Directionality(
          textDirection: TextDirection.rtl,
          child: Row(children: [Text(headText, style: StyleManager.primeStyle)]),
        ),
      if(isHeadText)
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
                          color: Color(0xFF94A3B8),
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
  String fontFamily = 'GE',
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
                        '    $hintText',
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 12,
                          color: hintTextColor,
                          fontFamily: 'GE',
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
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        fontFamily: fontFamily,
                      ),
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

Widget expansionMultiSelectDropdown({
  required BuildContext context,
  required String headText,
  required List<String> items,
  required List<String> selectedItems,
  required void Function(List<String>) onChanged,
  required ValueNotifier<bool> isExpanded,
  String? Function(List<String>?)? validator,
  bool isHeadText = true,
  bool showMoreButton = false,
  String hintText = 'اختر من القائمة',
  VoidCallback? onMoreTap,
}) {
  return ValueListenableBuilder<bool>(
    valueListenable: isExpanded,
    builder: (context, expanded, _) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isHeadText)
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(headText, style: StyleManager.primeStyle),
            ),
          if (isHeadText) const SizedBox(height: 5),
          GestureDetector(
            onTap: () => isExpanded.value = !expanded,
            child: Container(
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
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                child: Row(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      hintText,
                      style: StyleManager.primeStyle.copyWith(
                        color: Color(0xFF94A3B8),
                        fontSize: 12,
                      ),
                    ),
                    Icon(
                      expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      color: Color(0xFF475569),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (expanded)
            StatefulBuilder(
              builder: (context, setState) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: FormField<List<String>>(
                      initialValue: selectedItems,
                      validator: validator,
                      builder: (state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...items.map((item) {
                              return Directionality(
                                textDirection: TextDirection.ltr,
                                child: CheckboxListTile(
                                  value: selectedItems.contains(item),
                                  activeColor: Colors.white,
                                  checkColor: Color(0xFF475569),
                                  onChanged: (val) {
                                    if (val == true) {
                                      selectedItems.add(item);
                                    } else {
                                      selectedItems.remove(item);
                                    }
                                    onChanged(List<String>.from(selectedItems));
                                    state.didChange(selectedItems);
                                  },
                                  controlAffinity: ListTileControlAffinity.leading,
                                  contentPadding: EdgeInsets.zero,
                                  visualDensity: VisualDensity(horizontal: 0, vertical: -4),
                                  title: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Spacer(),
                                      Text(
                                        item,
                                        style: StyleManager.primeStyle.copyWith(
                                          fontSize: 12,
                                          color: Color(0xFF475569),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                            if (state.hasError)
                              Padding(
                                padding: const EdgeInsets.only(right: 10, top: 4),
                                child: Text(
                                  state.errorText!,
                                  style: TextStyle(color: Colors.red, fontSize: 12),
                                ),
                              ),
                            if (showMoreButton && onMoreTap != null)
                              GestureDetector(
                                onTap: onMoreTap,
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Container(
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
                                        'المزيد',
                                        style: TextStyle(
                                          height: 1.05,
                                          fontSize: 14,
                                          color: Color(0xFF475569),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                );
              },
            ),
        ],
      );
    },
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
          builder:
              (context) => CenterDetailesScreen(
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

Widget adminServiceCenterCard({
  required String name,
  required String address,
  required double rating,
  required int reviewCount,
  required String serviceType,
  required String imagePath,
  Color backgroundColor = const Color(0xFFC2C9D4),
  double borderRadius = 12,
  Color shadowColor = Colors.black12,
  required bool isSwitched,
  required ValueChanged<bool> onSwitchChanged,
  required BuildContext context,
}) => InkWell(
  onTap: () {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder:
            (context) => CenterAdminDetailes(
          name: name,
          imgPath: imagePath,
          phoneNumber: '01023456789 - 01123456789',
          governorate: 'القاهرة',
          district: 'مدينة نصر',
          address: 'شارع النزهة أمام الرقابة الإدارية',
        ),
      ),
    );
  },
  borderRadius: BorderRadius.circular(borderRadius),
  child: Material(
    color: Colors.transparent,
    child: Container(
      height: MediaQuery.of(context).size.height * 0.18,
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
                  Row(
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: ColorManager.primeColor,
                        ),
                      ),
                      Expanded(child: Container()),
                      customSwitch(
                        onSwitchChanged: onSwitchChanged,
                        isSwitched: isSwitched,
                      ),
                    ],
                  ),

                  // Address
                  Text(address, style: StyleManager.primeStyle),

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

Widget customSwitch({
  required bool isSwitched,
  double width = 34,
  double high = 22,
  double widthBall = 12,
  double highBall = 12,
  required void Function(bool) onSwitchChanged,
}) {
  return GestureDetector(
    onTap: () => onSwitchChanged(!isSwitched),
    child: AnimatedContainer(
      duration: Duration(milliseconds: 200),
      width: width,
      height: high,
      padding: EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: isSwitched ? Color(0xFF11AD34) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSwitched ? Color(0xFF11AD34) : ColorManager.primeColor,
          width: 1.5,
        ),
      ),
      child: Align(
        alignment: isSwitched ? Alignment.centerLeft : Alignment.centerRight,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          width: widthBall,
          height: highBall,
          decoration: BoxDecoration(
            color: isSwitched ? Colors.white : Color(0xFF64748B),
            shape: BoxShape.circle,
          ),
        ),
      ),
    ),
  );
}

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
        Navigator.of(context, rootNavigator: true).push(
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
);

Widget servicesList({required String serviceName, Function()? onTap}) =>
    Material(
      color: Colors.transparent,
      child: InkWell(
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
      ),
    );

Widget servicesListBuilder() => BuildCondition(
  condition: true,
  builder:
      (context) => ListView.separated(
        clipBehavior: Clip.none,
        padding: EdgeInsets.symmetric(horizontal: 10),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return servicesList(
            serviceName: servicesListData[index],
            onTap: () {
              Navigator.of(context, rootNavigator: true).push(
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
            reviewText:
                'تعتبر الخدمة المقدمة خيارًا جيدًا للحفاظ على السيارة تحت السيطرة . أرشحه بشدة ',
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

Widget fieldBuilder({
  required String iconLocation,
  required String headerText,
  required Widget body,
  double? height,
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Row(
      children: [
        SvgPicture.asset(iconLocation, width: 20, height: 20),
        Text(
          ' $headerText',
          style: StyleManager.primeStyle.copyWith(color: Color(0xFF475569)),
        ),
      ],
    ),
    SizedBox(height: height ?? 0),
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
      padding:
          padding ?? const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
      decoration: BoxDecoration(
        color:
            isSelected
                ? (selectedColor ?? ColorManager.primeColor) // رمادي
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
              child:
                  isSelected && selectedIconPath != null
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
                color:
                    isSelected
                        ? (selectedTextColor ?? Colors.white)
                        : (unselectedTextColor ?? ColorManager.primeColor),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget processingOrderCard({
  required String status,
  required String imagePath,
  required String name,
  required String address,
  required String service,
  required String date,
  required String time,
  required BuildContext context,
}) => Padding(
  padding: const EdgeInsets.symmetric(horizontal: 8),
  child: Container(
    padding: EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 0)),
      ],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: getStatusBgColor(status),
                    border: Border.all(
                      color: getStatusBoarderColor(status),
                      width: 0.5,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    status,
                    style: StyleManager.primeStyle.copyWith(
                      fontSize: 12,
                      color: getStatusBoarderColor(status),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        name,
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        address,
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10),
        Container(height: 1, width: double.infinity, color: Color(0xFFE3E3E3)),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service,
                  style: StyleManager.primeStyle.copyWith(
                    color: Color(0xFF475569),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'التاريخ:   $date',
                  style: StyleManager.primeStyle.copyWith(
                    fontSize: 12,
                    color: Color(0xFF475569),
                  ),
                ),
                Text(
                  'الوقت:   $time',
                  style: StyleManager.primeStyle.copyWith(
                    fontSize: 12,
                    color: Color(0xFF475569),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    if (status == 'مقبول') {
                      showRatingDialog(context);
                    } else if (status == 'إعتذار') {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          transitionDuration: Duration(milliseconds: 300),
                          transitionsBuilder: (
                            context,
                            animation,
                            secondaryAnimation,
                            child,
                          ) {
                            return FadeTransition(
                              opacity: CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOut,
                              ),
                              child: child,
                            );
                          },
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  BookingScreen(
                                    name: name,
                                    address: address,
                                    imagePath: imagePath,
                                  ),
                        ),
                      );
                    } else if (status == 'تأجيل') {
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('لا توجد صفحة لهذا الحالة')),
                      );
                    }
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: ColorManager.primeColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      getStatusTxtButton(status),
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 10),
              Expanded(
                child: Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 0),
                        blurRadius: 4,
                        color: Colors.black12,
                      ),
                    ],
                  ),
                  child: Text(
                    'اتصال',
                    style: StyleManager.primeStyle.copyWith(
                      fontSize: 12,
                      color: Color(0xFF475569),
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
);

Widget lastOrderCard({
  required String status,
  required String imagePath,
  required String name,
  required String address,
  required String service,
  required String date,
  required String time,
  required double rating,
  required BuildContext context,
}) => Padding(
  padding: const EdgeInsets.symmetric(horizontal: 8),
  child: Container(
    padding: EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 0)),
      ],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: getStatusBgColor(status),
                    border: Border.all(
                      color: getStatusBoarderColor(status),
                      width: 0.5,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    status,
                    style: StyleManager.primeStyle.copyWith(
                      fontSize: 12,
                      color: getStatusBoarderColor(status),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        name,
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        address,
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10),
        Container(height: 1, width: double.infinity, color: Color(0xFFE3E3E3)),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      service,
                      style: StyleManager.primeStyle.copyWith(
                        color: Color(0xFF475569),
                      ),
                    ),
                    Expanded(child: Container()),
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
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Text(
                  'التاريخ:   $date',
                  style: StyleManager.primeStyle.copyWith(
                    fontSize: 12,
                    color: Color(0xFF475569),
                  ),
                ),
                Text(
                  'الوقت:   $time',
                  style: StyleManager.primeStyle.copyWith(
                    fontSize: 12,
                    color: Color(0xFF475569),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Expanded(
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    transitionDuration: Duration(milliseconds: 300),
                    transitionsBuilder: (
                      context,
                      animation,
                      secondaryAnimation,
                      child,
                    ) {
                      return FadeTransition(
                        opacity: CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOut,
                        ),
                        child: child,
                      );
                    },
                    pageBuilder:
                        (context, animation, secondaryAnimation) =>
                            BookingScreen(
                              name: name,
                              address: address,
                              imagePath: imagePath,
                            ),
                  ),
                );
              },
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: ColorManager.primeColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  getStatusTxtButton(status),
                  style: StyleManager.primeStyle.copyWith(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  ),
);

Widget processingOrderCardBuilder() => BuildCondition(
  condition: true,
  fallback:
      (context) => Center(
        child: CircularProgressIndicator(color: ColorManager.primeColor),
      ),
  builder:
      (context) => ListView.separated(
        clipBehavior: Clip.none,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          List<String> statusList = ['مقبول', 'إعتذار', 'تأجيل'];
          return processingOrderCard(
            status: statusList[index],
            context: context,
            imagePath: 'assets/images/testServices.png',
            name: 'الميكانيكي',
            address: 'مدينة نصر - القاهرة',
            service: 'خدمة السيارة',
            date: '20  ديسمبر  2024',
            time: '00 : 3 - 00 : 4 مساءً',
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: 20),
        itemCount: 3,
      ),
);

Widget lastOrderCardBuilder() => BuildCondition(
  condition: true,
  fallback:
      (context) => Center(
        child: CircularProgressIndicator(color: ColorManager.primeColor),
      ),
  builder:
      (context) => ListView.separated(
        clipBehavior: Clip.none,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          List<String> statusList = ['تم الإنهاء'];
          return lastOrderCard(
            status: statusList[index],
            context: context,
            imagePath: 'assets/images/testServices.png',
            name: 'الميكانيكي',
            address: 'مدينة نصر - القاهرة',
            service: 'خدمة السيارة',
            date: '20  ديسمبر  2024',
            time: '00 : 3 - 00 : 4 مساءً',
            rating: 4.5,
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: 20),
        itemCount: 1,
      ),
);

Widget vehicleCard({
  required String imagePath,
  required String carBrand,
  required String carModel,
  required String carPlateNumber,
  required String carNumber,
  required String carDate,
  required XFile? carImage,
  required XFile? plateImage,
  required XFile? forwardLicenseImage,
  required XFile? backwardLicenseImage,
  required BuildContext context,
}) => InkWell(
  onTap: () {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder:
            (context) => CarDetailesScreen(
              carImage: carImage,
              carNumber: carNumber,
              carPlateNumber: carPlateNumber,
              plateImage: plateImage,
              forwardLicenseImage: forwardLicenseImage,
              backwardLicenseImage: backwardLicenseImage,
              carBrand: carBrand,
              carModel: carModel,
              carDate: carDate,
            ),
      ),
    );
  },
  child: Container(
    width: double.infinity,
    height: MediaQuery.of(context).size.height * 0.28,
    padding: EdgeInsets.only(top: 20, bottom: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(blurRadius: 4, offset: Offset(0, 0), color: Colors.black12),
      ],
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(
                      carBrand,
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(carModel, style: StyleManager.primeStyle),
                  ),
                  SizedBox(height: 5),
                  Container(
                    width: double.infinity,
                    height: 1,
                    color: Color(0xFFE3E3E3),
                  ),
                  SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(
                      carPlateNumber,
                      style: StyleManager.primeStyle.copyWith(
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(
                      carNumber,
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        fontFamily: 'Montserrat',
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Image.asset(imagePath, matchTextDirection: true),
              ),
            ),
          ],
        ),
        Expanded(child: Container()),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    AppCubit.get(context).changeNavBarIndex(1);
                    AppCubit.get(context).navigatorKey.currentState?.push(
                      MaterialPageRoute(builder: (context) => ServicesScreen()),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 4,
                          offset: Offset(0, 0),
                          color: Colors.black12,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        'حجز خدمة',
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 12,
                          color: Color(0xFF475569),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: () {
                    showSimpleDialog(
                      context,
                      'هل أنت متأكد من حذف السيارة ؟',
                        (){Navigator.pop(context);},
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Color(0xFFD12E34)),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 4,
                          offset: Offset(0, 0),
                          color: Colors.black12,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        'حذف',
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 12,
                          color: Color(0xFFD12E34),
                        ),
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
);

Widget vehicleCardBuilder() => BuildCondition(
  condition: true,
  builder:
      (context) => ListView.separated(
        clipBehavior: Clip.none,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        physics: BouncingScrollPhysics(),
        itemBuilder:
            (context, index) => vehicleCard(
              imagePath: 'assets/images/car.png',
              carImage: null,
              carBrand: 'Suzuki',
              carModel: 'Suzuki Baleno',
              carPlateNumber: 'ق ن و 1234',
              carNumber: 'VF1ABCD1234567890',
              carDate: '2020',
              plateImage: null,
              forwardLicenseImage: null,
              backwardLicenseImage: null,
              context: context,
            ),
        separatorBuilder: (context, index) => SizedBox(height: 20),
        itemCount: 1,
      ),
  fallback:
      (context) => Center(
        child: CircularProgressIndicator(color: ColorManager.primeColor),
      ),
);

Widget centerOrder({
  required BuildContext context,
  required String name,
  required String address,
  required List<String> services,
  required String date,
  required String time,
  required String status,
  required String imgPath,
  required String brand,
  required String carYear,
  required String model,
  required String phoneNumber,
  required String detailes,
  int? servicesNumber,
}) {
  final int serviceCount = servicesNumber ?? services.length;
  return InkWell(
    onTap: (){
      final int servicesNumber = services.length;
      if(status == 'قيد الانتظار') {
        Navigator.of(context, rootNavigator: true).push(
          MaterialPageRoute(
              builder:
                  (context) => CenterOrderDetailes(
                name: name,
                address: address,
                servicesNumber: serviceCount,
                services: services,
                brand: brand,
                carYear: carYear,
                model: model,
                date: date,
                time: time,
                detailes: detailes,
                phoneNumber: phoneNumber,
              )
          ),
        );
      }
    },
    child: Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          boxShadow: [BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 0)
          )],
          color: Colors.white
      ),
      width: double.infinity,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: StyleManager.primeStyle.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w700
                        ),
                      ),
                      Text(
                          address,
                          style: StyleManager.primeStyle
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                      color: getStatusBgColor(status),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                          width: 0.5,
                          color: getStatusBoarderColor(status)
                      )
                  ),
                  child: Text(
                    status,
                    style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        color: getStatusBoarderColor(status)
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            color: Color(0xFFE3E3E3),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        services.length == 1
                            ? services[0]
                            : services.join(' - '),
                        style: StyleManager.primeStyle.copyWith(
                            color: Color(0xFF475569)
                        ),
                      ),
                      SizedBox(height: 10,),
                      Text(
                          'التاريخ :   $date',
                          style: StyleManager.primeStyle.copyWith(
                              fontSize: 12,
                              color: Color(0xFF475569)
                          )
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [BoxShadow(
                          blurRadius: 4,
                          offset: Offset(0, 0),
                          color: Colors.black12
                      )]
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      imgPath,

                    ),
                  ),
                ),
              ],
            ),
          ),
          if(status == 'مقبول')
            Column(
              children: [
                InkWell(
                  onTap: (){
                    showDetailesDialog(context);
                  },
                  child: Container(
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
                      'إضافة ملاحظات ',
                      style: TextStyle(
                        height: 1.05,
                        fontSize: 12,
                        color: Color(0xFF475569),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10,)
              ],
            ),
        ],
      ),
    ),
  );
}

Widget centerOrderBuilder () => BuildCondition(
  condition: true,
  fallback:
      (context) => Center(
    child: CircularProgressIndicator(color: ColorManager.primeColor),
  ),
  builder:
      (context) => ListView.separated(
    clipBehavior: Clip.none,
    shrinkWrap: true,
    scrollDirection: Axis.vertical,
    physics: BouncingScrollPhysics(),
    itemBuilder: (context, index) {
      List<String> statusList = ['قيد الانتظار', 'مقبول'];
      return centerOrder(
        status: statusList[index],
        context: context,
        imgPath: 'assets/images/Kia.png',
        name: 'Jenny Wilson',
        address: 'مصر الجديدة - القاهرة',
        services: ['التزييت','الإطارات والعجلات'],
        date: '20  ديسمبر  2024',
        time: '00 : 3 - 00 : 4 مساءً',
        brand: 'SKODA',
        model: 'Kodiaq',
        carYear: '2020',
        phoneNumber: '01023456789 - 01123456789',
        detailes: 'السيارة تعاني من مشكلة تسريب زيت واضح، حيث لوحظ وجود بقع زيت تحت السيارة بعد الوقوف لفترة، مع انخفاض مستوى الزيت بشكل ملحوظ. يرجى التحقق من مصدر التسريب وإجراء الصيانة اللازمة.'
      );
    },
    separatorBuilder: (context, index) => SizedBox(height: 20),
    itemCount: 2,
  ),
);

Widget maintenanceHistory ({
  required String name,
  required String address,
  required String service,
  required String carModel,
  required String date,
  required String time,
  required String notes,
}) => Container(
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
          name,
          style: StyleManager.primeStyle.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          address,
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
          service,
          style: StyleManager.primeStyle.copyWith(
            color: Color(0xFF475569),
          ),
        ),
      ),
      SizedBox(height: 5,),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          carModel,
          style: StyleManager.primeStyle.copyWith(
            color: Color(0xFF475569),
          ),
        ),
      ),
      SizedBox(height: 5),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          'التاريخ :  $date',
          style: StyleManager.primeStyle.copyWith(
            fontSize: 12,
            color: Color(0xFF475569),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          'الوقت :  $time',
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
            notes,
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
);

Widget addRequestCard({
  required String name,
  required String address,
  required List<List<String>> carModels,
  required BuildContext context,
}) => Padding(
  padding: const EdgeInsets.symmetric(horizontal: 12),
  child: Container(
    padding: EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 0)),
      ],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        name,
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        address,
                        style: StyleManager.primeStyle.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10),
        Container(height: 1, width: double.infinity, color: Color(0xFFE3E3E3)),
        SizedBox(height: 10),
        ListView.separated(
          shrinkWrap: true,
          clipBehavior: Clip.none,
          scrollDirection: Axis.vertical,
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 12),
          itemCount: carModels.length,
          itemBuilder: (context, index) {
            final model = carModels[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(model[0], style: StyleManager.primeStyle),
                  Text('/', style: StyleManager.primeStyle),
                  Text(model[1], style: StyleManager.primeStyle),
                  Text('/', style: StyleManager.primeStyle),
                  Text(model[2], style: StyleManager.primeStyle),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) => SizedBox(height: 5),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: (){},
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: ColorManager.primeColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'قبول',
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10,),
              Expanded(
                child: InkWell(
                  onTap: ()=> showSimpleDialog(
                      context,
                      'هل أنت متأكد من رفض الطلب ؟',
                      (){Navigator.pop(context);}
                    ),
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 4,
                          offset: Offset(0, 0),
                          color: Colors.black12
                        )
                      ]
                    ),
                    child: Text(
                      'رفض',
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        color: Color(0xFF475569),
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
);

Widget addRequestCardBuilder() => BuildCondition(
  condition: true,
  fallback:
      (context) => Center(
    child: CircularProgressIndicator(color: ColorManager.primeColor),
  ),
  builder:
      (context) => ListView.separated(
    clipBehavior: Clip.none,
    shrinkWrap: true,
    scrollDirection: Axis.vertical,
    physics: BouncingScrollPhysics(),
    padding: EdgeInsets.symmetric(horizontal: 8),
    itemBuilder: (context, index) {
      List<List<List<String>>> allModels = [
        [
          ['Suzuki','Baleno','2020'],
          ['Toyota','Yaris','2019'],
        ],
        [
          ['Nissan','Sunny','2021'],
          ['Hyundai','Elantra','2018'],
        ],
      ];

      return addRequestCard(
        context: context,
        name: 'الميكانيكي',
        address: 'مدينة نصر - القاهرة',
        carModels: allModels[index],
      );
    },
    separatorBuilder: (context, index) => SizedBox(height: 20),
    itemCount: 2,
  ),
);

Color getStatusBoarderColor(String status) {
  if (status == 'مقبول' || status == 'تم الإنهاء') {
    return Color(0xFF11AD34);
  } else if (status == 'إعتذار') {
    return Color(0xFFEA4335);
  } else if (status == 'تأجيل') {
    return Color(0xFFFB923C);
  } else if (status == 'قيد الانتظار'){
    return Color(0xFF304FFE);
  } else {
    return Colors.grey;
  }
}

Color getStatusBgColor(String status) {
  if (status == 'مقبول' || status == 'تم الإنهاء') {
    return Color(0xFF00CB87).withOpacity(0.1);
  } else if (status == 'إعتذار') {
    return Color(0xFFEA4335).withOpacity(0.1);
  } else if (status == 'تأجيل') {
    return Color(0xFFFB923C).withOpacity(0.1);
  } else if (status == 'قيد الانتظار') {
    return Color(0xFF304FFE).withOpacity(0.1);
  } else {
    return Colors.grey;
  }
}

String getStatusTxtButton(String status) {
  if (status == 'مقبول') {
    return 'إنهاء';
  } else if (status == 'إعتذار' || status == 'تم الإنهاء') {
    return 'حجز مرة أخرى';
  } else if (status == 'تأجيل') {
    return 'قبول';
  } else {
    return '';
  }
}

void showRatingDialog(BuildContext context) {
  int selectedStars = 0;
  TextEditingController feedbackController = TextEditingController();

  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        backgroundColor: ColorManager.primeColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'ما تقييمك للخدمة ؟',
                  style: StyleManager.primeStyle.copyWith(color: Colors.white),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    bool isSelected = selectedStars > index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedStars = index + 1;
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child:
                            isSelected
                                ? SvgPicture.asset(
                                  'assets/icons/fullStar.svg',
                                  width: 28,
                                  height: 28,
                                )
                                : SvgPicture.asset(
                                  'assets/icons/emptyStar.svg',
                                  width: 28,
                                  height: 28,
                                ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 10),
                Container(
                  height: 123,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.transparent),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4,
                        spreadRadius: 0,
                        color: Colors.black12,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Scrollbar(
                    child: SingleChildScrollView(
                      child: TextFormField(
                        controller: feedbackController,
                        maxLines: null,
                        keyboardType: TextInputType.multiline,
                        style: StyleManager.primeStyle.copyWith(fontSize: 12),
                        decoration: InputDecoration(
                          hintText: 'ماهي مشكلتك ؟',
                          hintStyle: StyleManager.primeStyle.copyWith(
                            fontSize: 12,
                            color: ColorManager.secColor,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 40,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // هنا تقدر تبعت التقييم أو تغلق بس
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Color(0xFF475569),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('تقييم'),
                  ),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}

void showDetailesDialog(BuildContext context) {
  TextEditingController feedbackController = TextEditingController();

  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        backgroundColor: ColorManager.primeColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'ما ملاحظاتك للخدمة ؟',
                  style: StyleManager.primeStyle.copyWith(color: Colors.white),
                ),
                SizedBox(height: 10),
                Container(
                  height: 123,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.transparent),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4,
                        spreadRadius: 0,
                        color: Colors.black12,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Scrollbar(
                    child: SingleChildScrollView(
                      child: TextFormField(
                        controller: feedbackController,
                        maxLines: null,
                        keyboardType: TextInputType.multiline,
                        style: StyleManager.primeStyle.copyWith(fontSize: 12),
                        decoration: InputDecoration(
                          hintText: 'ملاحظات',
                          hintStyle: StyleManager.primeStyle.copyWith(
                            fontSize: 12,
                            color: ColorManager.secColor,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 40,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // هنا تقدر تبعت التقييم أو تغلق بس
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Color(0xFF475569),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('إضافة'),
                  ),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}

void showSimpleDialog(BuildContext context, String headText, Function()? onTap) {
  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        backgroundColor: ColorManager.primeColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10),
                Text(
                  headText,
                  style: StyleManager.primeStyle.copyWith(
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 10),
                loginButton(
                  onTap: onTap,
                  bgColor: Colors.white,
                  radiusColor: Colors.white,
                  textButton: 'تأكيد',
                  textColor: ColorManager.primeColor,
                ),
                SizedBox(height: 5),
                loginButton(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  bgColor: ColorManager.primeColor,
                  radiusColor: ColorManager.primeColor,
                  textButton: 'إلغاء',
                  textColor: Colors.white,
                ),
              ],
            );
          },
        ),
      );
    },
  );
}

void showDateTimeDialog(BuildContext context) {
  int selectedDay = DateTime.now().day;
  int selectedYear = DateTime.now().year;
  TimeOfDay selectedTime = TimeOfDay.now();
  final now = TimeOfDay.fromDateTime(DateTime.now());

  int selectedHour = now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod;
  int selectedMinute = now.minute;
  bool isAm = now.period == DayPeriod.am;

  final hourController = FixedExtentScrollController(initialItem: selectedHour - 1); // من 1 إلى 12
  final minuteController = FixedExtentScrollController(initialItem: selectedMinute); // من 0 إلى 59
  final periodController = FixedExtentScrollController(initialItem: isAm ? 0 : 1); // 0 = صباحًا, 1 = مساءً


  // قائمة الشهور بالعربي
  List<String> arabicMonths = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  // اسم الشهر الحالي
  String selectedMonthName = arabicMonths[DateTime.now().month - 1];

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: ColorManager.primeColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: StatefulBuilder(
          builder: (context, setState) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 400),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'طلب تأجيل',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildDropdown<int>(
                          label: 'يوم',
                          value: selectedDay,
                          items: List.generate(31, (index) => index + 1),
                          onChanged: (val) => setState(() => selectedDay = val!),
                        ),
                        SizedBox(width: 5,),
                        _buildDropdown<String>(
                          label: 'شهر',
                          value: selectedMonthName,
                          items: arabicMonths,
                          onChanged: (val) => setState(() => selectedMonthName = val!),
                        ),
                        SizedBox(width: 5,),
                        _buildDropdown<int>(
                          label: 'سنة',
                          value: selectedYear,
                          items: List.generate(5, (index) => DateTime.now().year + index),
                          onChanged: (val) => setState(() => selectedYear = val!),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    Stack(
                      children: [
                        Positioned(
                          top: 30,
                          left: 0,
                          right: 0,
                          child: Divider(color: Colors.white.withOpacity(0.5), thickness: 1),
                        ),
                        Positioned(
                          bottom: 30,
                          left: 0,
                          right: 0,
                          child: Divider(color: Colors.white.withOpacity(0.5), thickness: 1),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildNumberPicker(
                              value: selectedMinute,
                              min: 0,
                              max: 59,
                              controller: minuteController,
                              onChanged: (val) => setState(() => selectedMinute = val),
                            ),
                            SizedBox(width: 10),
                            _buildNumberPicker(
                              value: selectedHour,
                              min: 1,
                              max: 12,
                              controller: hourController,
                              onChanged: (val) => setState(() => selectedHour = val),
                            ),
                            SizedBox(width: 10),
                            _buildTextPicker(
                              items: ['صباحاً', 'مساءً'],
                              selectedIndex: isAm ? 0 : 1,
                              controller: periodController,
                              onChanged: (val) => setState(() => isAm = val == 0),
                            ),
                          ],
                        ),
                      ],
                    ),


                    SizedBox(height: 24),
                    SizedBox(
                      height: 40,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          String formattedDate = 'التاريخ: $selectedDay $selectedMonthName $selectedYear';

                          // تكوين الوقت
                          String period = isAm ? 'صباحاً' : 'مساءً';
                          String hour12 = selectedHour.toString().padLeft(2, '0');
                          String minute = selectedMinute.toString().padLeft(2, '0');
                          String formattedTime = 'الوقت: $hour12:$minute $period';

                          print(formattedDate);
                          print(formattedTime);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Color(0xFF475569),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text('تأكيد'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    },
  );
}

Widget _buildDropdown<T>({
  required String label,
  required T value,
  required List<T> items,
  required ValueChanged<T?> onChanged,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
      SizedBox(height: 4),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: DropdownButton<T>(
          value: value,
          menuMaxHeight: 300,
          dropdownColor: Colors.white,
          items: items
              .map((e) => DropdownMenuItem<T>(
            value: e,
            child: Text(e.toString(), style: TextStyle(color: Color(0xFF475569),fontSize: 12)),
          ))
              .toList(),
          onChanged: onChanged,
          underline: SizedBox(),
          isDense: true,
        ),
      ),
    ],
  );
}

Widget _buildNumberPicker({
  required int value,
  required int min,
  required int max,
  required ValueChanged<int> onChanged,
  required FixedExtentScrollController controller,
}) {
  return SizedBox(
    height: 120,
    width: 60,
    child: ListWheelScrollView.useDelegate(
      controller: controller,
      itemExtent: 40,
      diameterRatio: 1.5,
      onSelectedItemChanged: (index) => onChanged(index + min),
      physics: FixedExtentScrollPhysics(),
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: max - min + 1,
        builder: (context, index) {
          final val = index + min;
          final isSelected = val == value;
          return Center(
            child: Text(
              val.toString().padLeft(2, '0'),
              style: TextStyle(
                fontSize: isSelected ? 20 : 16,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Color(0xFF94A3B8),
              ),
            ),
          );
        },
      ),
    ),
  );
}

Widget _buildTextPicker({
  required List<String> items,
  required int selectedIndex,
  required ValueChanged<int> onChanged,
  required FixedExtentScrollController controller,
}) {
  return SizedBox(
    height: 120,
    width: 80,
    child: ListWheelScrollView.useDelegate(
      controller: controller,
      itemExtent: 40,
      diameterRatio: 1.5,
      onSelectedItemChanged: onChanged,
      physics: FixedExtentScrollPhysics(),
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: items.length,
        builder: (context, index) {
          final isSelected = index == selectedIndex;
          return Center(
            child: Text(
              items[index],
              style: TextStyle(
                fontSize: isSelected ? 20 : 18,
                fontFamily: 'GE',
                color: isSelected ? Colors.white : Color(0xFF94A3B8),
              ),
            ),
          );
        },
      ),
    ),
  );
}




