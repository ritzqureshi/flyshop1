abstract class Constant {
  Constant._();
  //*********--------Production/Live URLs-------*********
  static const baseUrl = 'https://b2c.flyshop.tech/';
  static const apiBaseUrl = 'https://flyshop-api.ikotech.xyz/api/';
  static const rootID = "670e23dce5b120d6b00f19d2";
  static const xPassKey =
      'SDFDS32SDF3243ERWE32432HFGHFG5FDFD213213KJKJKJ988DFEWEW';
  static var companyName = 'FlyShop';
  static var companyLogo = 'assets/images/applogo.png';
  static var companyHomeBanner = 'assets/images/homeScreen.png';
  static List<String> bannerImages = [Constant.companyHomeBanner];
  static var backgroundThemeColor = '';
  static var textColour = '';
  static const splashSettingApi = '${apiBaseUrl}get-theme-banner?rootId=$rootID';
  static const welcomContentApi = '${apiBaseUrl}app-slider-content?rootId=$rootID';
  static const headerBoxesApi = '${apiBaseUrl}white-label-details?rootId=$rootID';
  static const offerAndDealsAPi = '${apiBaseUrl}offers-and-deals?rootId=$rootID';
  static const popularDestinationApi =
      '${apiBaseUrl}popular-destination-list?rootId=$rootID';
  static const airlineOfferApiStr = '${apiBaseUrl}exclusive-offer?rootId=$rootID';//'${apiBaseUrl}airline-offer?rootId=$rootID';
  static const couponOfferApiStr = '${apiBaseUrl}coupon-offer-list?rootId=$rootID';
  static const topFlightRouteApi = '${apiBaseUrl}top-flight-route?rootId=$rootID';
  static const testimonialApi = '${apiBaseUrl}testimonial-list?rootId=$rootID';
  static const faqApi = '${apiBaseUrl}faqs-list?rootId=670e23dce5b120d6b00f19d2';
  static const travelBlogApi = '${apiBaseUrl}blog-list?rootId=$rootID';
  static const travelBlogDetailsApi =
      '${apiBaseUrl}blog-details?rootId=$rootID';
  static const whyWithUsApi = '${apiBaseUrl}why-with-us?rootId=$rootID';
  static const flightCitySearchApi = '${apiBaseUrl}flight-destingation?keyword=';
  static const hotelCitySearchApi =
      '${apiBaseUrl}hotel-city-list?keyword=';
  static const busCitySearchApi =
      '${apiBaseUrl}bus-city-list?keyword=';
  static const holidayCitySearchApi =
      '${apiBaseUrl}holiday-city?passkey=';
  static const loginAuthSendOtpApi = "${apiBaseUrl}send-otp?mobile=";
  static const customItemDrawerApi = "${apiBaseUrl}static-pages?rootId=$rootID";
  static const getUserDetailsApi = "${apiBaseUrl}user-profile?user_id=";
  static const updateUserDetailsApi = "${apiBaseUrl}update-user-profile?user_id=";
  static const customItemDrawerPageContentApi =
      "${apiBaseUrl}static-pages-details-by-id?rootId=$rootID&pageId=";
  static const loginAuthVerifyOtpApi =
      "${apiBaseUrl}verify-otp?";
  static const playStoreUrlAndroid =
      'https://play.google.com/store/apps/details?id=com.flyshop.flyshop&hl=en';


static const notificationLargeIcon = "@mipmap/ic_launcher";
static const notificationTransparentIcon = "@mipmap/ic_launcher";
static const appLogo = "assets/images/logo.png";

}
