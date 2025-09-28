
import '../../common/api_services.dart';
import '../../common/utils/constant.dart';
import '../../common/utils/functions.dart';

class UserProfileAction {
  static Future<Map<String, dynamic>> getProfileData(
      Map<String, dynamic> requestPayload) async {
    // try {
    final dioCommon = DioCommon();
    dioCommon.setUrl = "${Constant.getUserDetailsApi}${requestPayload['userID']}";
    dioCommon.setToken=requestPayload['token'];
    dioCommon.setPayload = (requestPayload);
    final response = await dioCommon.response;
    getLog(response, "title");
    if (response.statusCode==200) {
      final jsonData = (response.data);
      return jsonData;
    } else {
      FunctionsUtils.toastAlertNotification(
          "An error occurred");
      return {};
    }
   
  }

  //--------Update User Profile--------//
  static Future<dynamic> updateUserProfileApi(
    Map<String, dynamic> requestPayload,
  ) async {
    // try {
   
    final dioCommon = DioCommon();
    dioCommon.setUrl = "${Constant.updateUserDetailsApi}${requestPayload['user_id']}";
    dioCommon.setToken=requestPayload['token'];
    dioCommon.setPayload = (requestPayload);
    final response = await dioCommon.response;
    if (response.statusCode==200) {
      final jsonData = (response.data);
      return jsonData;
    } else {
      FunctionsUtils.toastAlertNotification(
           "An error occurred");
      return {};
    }
    
  }
}
