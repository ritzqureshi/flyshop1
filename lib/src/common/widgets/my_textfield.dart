import 'package:flutter/material.dart';

import '../utils/colours.dart';
import '../utils/functions.dart';


class MyTextField extends StatelessWidget {
  final EdgeInsetsGeometry? marginContainer;
  final bool? isObscured;
  final bool? isInputFormat;
  final bool readOnly;
  final TextCapitalization textCapitalization;
  final String? Function(String?)? validator;
  final Decoration? decorationContainer;
  final Function()? onSubmitTextField;
  final int? maxLength;
  final int? maxLines;
  final bool? autofocus;
  final FocusNode? focusNode;
  final FocusNode? focusNodeToRequest;
  final TextEditingController? textEditingController;
  final TextStyle? styleTextField;
  final TextInputAction? focusAction;
  final TextInputType? keyboardType;
  final String? labelTextTextField;
  final TextStyle? labelTextStyle;

  final InputDecoration? decorationTextField;
  final String? topLabelText;
  final TextStyle? topLabelTextStyle;
  final String? topTitle;
  final Widget? prefixIcon;

  const MyTextField({
    super.key,
    this.marginContainer,
    this.isObscured,
    this.validator,
    this.decorationContainer,
    this.onSubmitTextField,
    this.maxLength = 200,
    this.maxLines = 5,
    this.isInputFormat = false,
    this.readOnly = false,
    this.autofocus,
    this.focusNode,
    this.focusAction,
    this.textCapitalization=TextCapitalization.none,
    this.focusNodeToRequest,
    required this.textEditingController,
    this.styleTextField,
    this.decorationTextField,
    this.keyboardType,
    this.labelTextStyle,
    required this.labelTextTextField,
    this.topLabelText,
    this.topLabelTextStyle,
    this.topTitle = '',
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  mainAxisAlignment: MainAxisAlignment.start,
  children: [
    if (topLabelText != null && topLabelText!.isNotEmpty)
      Container(
        margin: const EdgeInsets.only(left: 7, bottom: 6),
        child: Text(
          topLabelText!,
          style: topLabelTextStyle ??
              const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
        ),
      ),
    TextFormField(
      onTap: onSubmitTextField,
      obscureText: isObscured ?? false,
      validator: validator,
      textInputAction: focusAction ?? TextInputAction.done,
      focusNode: focusNode,
      readOnly: readOnly,
      textCapitalization: textCapitalization,
      autofocus: autofocus ?? false,
      maxLength: maxLength,
      maxLines: maxLines ?? 1,
      inputFormatters:
          isInputFormat! ? FunctionsUtils.phoneInputFormatters() : null,
      style: styleTextField ?? const TextStyle(color: Colors.black),
      controller: textEditingController,
      keyboardType: keyboardType ?? TextInputType.text,
      decoration: decorationTextField ??
          InputDecoration(
            labelText: labelTextTextField,
            floatingLabelBehavior: FloatingLabelBehavior.never, 
            prefixIcon: prefixIcon ?? const Icon(Icons.mail),
            labelStyle:
                labelTextStyle ?? const TextStyle(color: Colors.grey),
            // ✅ better padding for text field
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 14),

            // ✅ proper rounded borders
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: MyColors.grey, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide:
                  BorderSide(color: MyColors.primaryColorOfApp, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.red, width: 1.8),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),

            // ✅ error text styling (won’t shrink field)
            errorStyle: const TextStyle(
              fontSize: 12,
              color: Colors.red,
              height: 1.2, // keeps error close but not overlapping
            ),
          ),
    ),
  ],
);

    // Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   mainAxisAlignment: MainAxisAlignment.start,
    //   children: [
    //     if (topLabelText != null&& topLabelText!.isNotEmpty)
    //       Container(
    //         margin: const EdgeInsets.only(left: 7),
    //         child: Text(
    //           topLabelText!,
    //           // style: topLabelTextStyle != null
    //           //     ? topLabelTextStyle
    //           //     : MyStyles.STYLE_col_primary_size_14_bold,
    //         ),
    //       ),
    //     Container(
    //       margin: marginContainer ??
    //           EdgeInsets.only(top: topLabelText == null ? 15 : 0),
    //       decoration: decorationContainer ??
    //           BoxDecoration(
    //             border: Border.all(color: MyColors.grey, width: 2.0),
    //             color: Colors.white,
    //             borderRadius: BorderRadius.circular(15),
    //           ),
    //       child: TextFormField(
    //         onTap: onSubmitTextField,
    //         obscureText: isObscured != null ? isObscured! : false,
    //         validator: validator,
    //         textInputAction: focusAction ?? TextInputAction.done,
    //         focusNode: focusNode,
    //         readOnly: readOnly,
    //         textCapitalization: textCapitalization,
    //         autofocus: autofocus != null ? autofocus! : false,
    //         maxLength: maxLength,
    //         maxLines: maxLines ?? 1,
    //         inputFormatters:
    //             isInputFormat! ? FunctionsUtils.phoneInputFormatters() : null,
    //         style: styleTextField ?? const TextStyle(color: Colors.black),
    //         controller: textEditingController,
    //         keyboardType: keyboardType ?? TextInputType.text,
    //         decoration: decorationTextField ??
    //             InputDecoration(
    //               // errorText: errorText,
    //               contentPadding: const EdgeInsets.symmetric(horizontal: 10),
    //               labelText: labelTextTextField,
    //               prefixIcon:
    //                   prefixIcon ?? const Icon(FontAwesomeIcons.envelope),
    //               labelStyle:
    //                   labelTextStyle ?? const TextStyle(color: Colors.grey),
    //               border: InputBorder.none,
    //             ),
    //       ),
    //     ),
    //   ],
    // );
  }
}
