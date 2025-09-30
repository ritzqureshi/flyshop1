import 'package:ikotech/main.dart';
import 'package:ikotech/src/data/model/LoginModel/user_model.dart';

import '../../common/api_services.dart';
import '../../common/utils/constant.dart';
import '../../common/utils/functions.dart';

class LoginAuthApi {
  static Future<dynamic> loginAndSendOTPApi(dynamic request) async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = "${Constant.loginAuthSendOtpApi}${request['mobile']}";
      dioCommon.setMethod = "POST";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final jsonData = (response.data);
        return jsonData;
      } else {
        getLog(response.statusMessage, "settingMet");
      }
    } catch (e) {
      getLog(e.toString(), "Error loginAndSendOTPApi");
    }
  }

  static Future<dynamic> loginAndVerifyOTPApi(dynamic request) async {
    try {
      getLog(
        "${Constant.loginAuthVerifyOtpApi}mobile=${request['mobile']}&otp=${request['otp']}",
        "loginUlr",
      );
      final dioCommon = DioCommon();
      dioCommon.setUrl =
          "${Constant.loginAuthVerifyOtpApi}mobile=${request['mobile']}&otp=${request['otp']}";
      dioCommon.setMethod = "POST";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final jsonData = (response.data);
        return jsonData;
      } else {
        return {"message": "User not found!", "status": false};
      }
    } catch (e) {
      FunctionsUtils.toastFailedNotification(e.toString(), seconds: 3);
      await Future.delayed(Duration(seconds: 2));
      navigatorKey.currentState?.pop();
      navigatorKey.currentState?.pop();
      getLog(e.toString(), "Error loginAndVerifyOTPApi");
    }
  }
}
