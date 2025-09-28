import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ikotech/src/common/session_services.dart';
import 'package:ikotech/src/data/api/user_profile_action.dart';

import '../../main.dart';
import '../common/utils/colours.dart';
import '../common/utils/functions.dart';
import '../common/widgets/my_button.dart';
import '../common/widgets/my_textfield.dart';
import '../data/model/LoginModel/user_model.dart';

class ProfileUpdateScreen extends StatefulWidget {
  final String? title;
  final UserModel? userModel;
  const ProfileUpdateScreen({super.key, this.title, required this.userModel});

  @override
  State<ProfileUpdateScreen> createState() => _ProfileUpdateScreenState();
}

class _ProfileUpdateScreenState extends State<ProfileUpdateScreen> {
  final firstNameController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    getProfileData();
  }

  @override
  void dispose() {
    firstNameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title ?? "Update Profle")),
      body: widget.userModel != null
          ? SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    const Text(
                      "Contact Person",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 8),
                    _buildTextField(
                      icon: Icons.person,
                      "Enter Your Name",
                      isRequired: true,
                      controller: firstNameController,
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            )
          : const Center(child: CupertinoActivityIndicator(radius: 30)),
      bottomNavigationBar: BottomAppBar(
        color: MyColors.white,
        child: MyButton(
          backgroundColor: Colors.blue,
          btnTextStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: MyColors.white,
            letterSpacing: 1,
          ),
          btnTxt: ("Submit"),
          onClick: () async {
            if (_formKey.currentState!.validate()) {
              dynamic requestPayload = {
                "user_id": widget.userModel?.user?.id,
                "fname": firstNameController.text,
                "email": widget.userModel?.user?.email,
                "token": widget.userModel?.token,
              };

              getLog(jsonEncode(requestPayload), "requestPayload");

              FunctionsUtils.loadingDialog(context);
              final resData = await UserProfileAction.updateUserProfileApi(
                requestPayload,
              );
              getLog(jsonEncode(resData), "resDataupdateUserProfileApi");
              if (resData['status']['success']) {
                navigatorKey.currentState!.pop();
                // navigatorKey.currentState!.pop();
                getProfileData();
                FunctionsUtils.toastSuccessNotification(resData['message']);
              } else {
                navigatorKey.currentState!.pop();
                FunctionsUtils.toastAlertNotification(resData['message']);
              }
            }
          },
        ),
      ),
    );
  }

  //------validator------//
  String? _validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'required';
    }
    return null;
  }

  String? _validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'required';
    }
    if (value.length < 10) {
      return 'Enter valid number';
    }
    return null;
  }

  Widget _buildTextField(
    String hintText, {
    IconData? icon,
    bool isNumber = false,
    bool isPan = false,
    bool isRequired = true,
    required TextEditingController controller,
    Function()? ontap,
  }) {
    return MyTextField(
      onSubmitTextField: ontap,
      validator: (isPan && isRequired)
          ? _validateNumber
          : (isRequired ? _validate : null),
      textEditingController: controller,
      autofocus: false,
      labelTextTextField: hintText,
      maxLines: 1,
      prefixIcon: icon != null ? Icon(icon) : null,

      keyboardType: isNumber ? TextInputType.number : null,
      topLabelText: hintText,
      maxLength: null,
    );
  }

  void getProfileData() async {
    dynamic resData = await UserProfileAction.getProfileData({
      "token": widget.userModel?.token,
      "userID": widget.userModel?.user?.id,
    });
    getLog(jsonEncode(resData), "profileData");
    widget.userModel!.user = User.fromJson(resData['user']);
    await SessionManager.saveUserDataLocally(
      userModel: widget.userModel,
      userCredential: null,
    );
    getLog(jsonEncode(widget.userModel?.toJson()), "UserData");

    setState(() {});
    if (widget.userModel != null) {
      firstNameController.text = widget.userModel?.user?.name ?? "";
    }
  }
}
