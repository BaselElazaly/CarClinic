import 'package:cars_project/shared/styles/colors.dart';
import 'package:cars_project/shared/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';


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

    return newValue.copyWith(
      text: newText,
      selection: newValue.selection,
    );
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
          style: StyleManager.primeStyle.copyWith(
            color: textColor
          )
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
      child: Center(
        child: textButton
      ),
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
        child: Row(
          children: [
            Text(headText, style: StyleManager.primeStyle),
          ],
        ),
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
                      textAlign:  TextAlign.right,
                      cursorColor: ColorManager.primeColor,
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        fontFamily: 'Cairo'
                      ),
                      decoration: InputDecoration(
                        hintText: hintText,
                        hintStyle: TextStyle(
                          color: Color(0xFFC2C9D4),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
        child: Row(
          children: [
            Text(headText, style: StyleManager.primeStyle),
          ],
        ),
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
                      textAlign:  controller.text ==""
                          ? TextAlign.right
                          : TextAlign.left,
                      cursorColor: ColorManager.primeColor,
                      style: StyleManager.primeStyle.copyWith(
                        fontSize: 12,
                        fontFamily: 'Cairo'
                      ),
                      decoration: InputDecoration(
                        hintText: hintText,
                        hintStyle: TextStyle(
                          color: Color(0xFFC2C9D4),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          children: [
            Text(headText, style: StyleManager.primeStyle),
          ],
        ),
      ),
      const SizedBox(height: 5),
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
                      value: field.value,
                      isExpanded: true,
                      hint: Text(
                        '',
                        style: StyleManager.primeStyle.copyWith(fontSize: 12, color: Colors.grey),
                      ),
                      icon: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF475569)),
                      ),
                      dropdownColor: Colors.white,
                      style: StyleManager.primeStyle.copyWith(fontSize: 14),
                      onChanged: (val) {
                        field.didChange(val);
                        onChanged(val);
                      },
                      items: items.map((item) {
                        return DropdownMenuItem<String>(
                          value: item,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Text(
                              item,
                              style: StyleManager.primeStyle.copyWith(fontSize: 14),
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




