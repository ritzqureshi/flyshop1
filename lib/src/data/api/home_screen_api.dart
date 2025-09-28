import 'package:ikotech/src/data/model/HomeModel/airline_offer_model.dart';
import 'package:ikotech/src/data/model/HomeModel/coupon_offer_model.dart';
import 'package:ikotech/src/data/model/HomeModel/faq_model.dart';
import 'package:ikotech/src/data/model/HomeModel/header_box_m.dart';
import 'package:ikotech/src/data/model/HomeModel/offer_deal_model.dart';
import 'package:ikotech/src/data/model/HomeModel/popular_destination_model.dart';
import 'package:ikotech/src/data/model/HomeModel/testimonial_model.dart';
import 'package:ikotech/src/data/model/HomeModel/travel_blog_model.dart';
import 'package:ikotech/src/data/model/HomeModel/why_with_us_model.dart';

import '../../common/api_services.dart';
import '../../common/utils/constant.dart';
import '../../common/utils/functions.dart';
import '../model/HomeModel/top_flight_route_model.dart';

class HomeScreenApi {
  static Future<HeaderBoxModel?> headerBoxMethodApi() async {
    try {
      // final dioCommon = DioCommon();
      // dioCommon.setUrl = Constant.headerBoxesApi;
      // dioCommon.setMethod = "GET";
      // final response = await dioCommon.response;
      final response = {
        "status": true,
        "data": {
          "id": "67d28082e5ab33c30c0fa412",
          "b2c_theme": 1,
          "flight": "1",
          "hotel": "1",
          "holiday": "1",
          "bus": "1",
          "cab_enquiry": "1",
          "activity": "0",
          "train": "1",
          "group_enquiry": "1",
          "visa": "1",
          "umrah": "0",
          "cruise": "0",
          "newcarbooking": "0",
          "SSR": "0",
          "cab": "0",
          "parentId": "67d28082e5ab33c30c0fa412",
        },
      };
      getLog(response, "headerBoxesApi");
      // if (response.statusCode == 200) {
      final headerBoxes = HeaderBoxModel.fromJson(response);
      return headerBoxes;
      // }
      // return null;
    } catch (e) {
      getLog(e.toString(), "Error headerBoxMethodApi");
      return null;
    }
  }

  static Future<List<OfferModel>?> offerAndDeals() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.offerAndDealsAPi;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final offerAndDeals = (response.data['data'] as List)
            .map((item) => OfferModel.fromJson(item))
            .toList();
        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error offerAndDeals");
      return null;
    }
  }

  static Future<List<PopularDestinationModel>?> popularDestinationApi() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.popularDestinationApi;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final offerAndDeals = (response.data['data'] as List)
            .map((item) => PopularDestinationModel.fromJson(item))
            .toList();
        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error popularDestinationApi");
      return null;
    }
  }

  static Future<List<AirlineOfferModel>?> airlineOfferApiMethod() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.airlineOfferApiStr;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;

      if (response.statusCode == 200) {
        final data = response.data['data'];
        // normalize into a list
        List<dynamic> rawList;
        if (data is List) {
          rawList = data;
        } else if (data is Map) {
          rawList = [data];
        } else {
          rawList = [];
        }

        final offerAndDeals = rawList
            .map((item) => AirlineOfferModel.fromJson(item))
            .toList();

        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error airlineOfferApiMethod");
      return null;
    }
  }

  // static Future<List<AirlineOfferModel>?> airlineOfferApiMethod() async {
  //   try {
  //     final dioCommon = DioCommon();
  //     dioCommon.setUrl = Constant.airlineOfferApiStr;
  //     dioCommon.setMethod = "GET";
  //     final response = await dioCommon.response;
  //     if (response.statusCode == 200) {
  //       final offerAndDeals = (response.data['airline_offers'] as List)
  //           .map((item) => AirlineOfferModel.fromJson(item))
  //           .toList();
  //       return offerAndDeals;
  //     }
  //     return null;
  //   } catch (e) {
  //     getLog(e.toString(), "Error airlineOfferApiMethod");
  //     return null;
  //   }
  // }
  // static Future<List<CouponOfferModel>?> couponOfferListMethod() async {
  //   try {
  //     final dioCommon = DioCommon();
  //     dioCommon.setUrl = Constant.couponOfferApiStr;
  //     dioCommon.setMethod = "GET";
  //     final response = await dioCommon.response;
  //     if (response.statusCode == 200) {
  //       final offerAndDeals = (response.data['coupon_offers'] as List)
  //           .map((item) => CouponOfferModel.fromJson(item))
  //           .toList();
  //       return offerAndDeals;
  //     }
  //     return null;
  //   } catch (e) {
  //     getLog(e.toString(), "Error couponOfferListMethod");
  //     return null;
  //   }
  // }
  static Future<List<CouponOfferModel>?> couponOfferListMethod() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.couponOfferApiStr;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;

      if (response.statusCode == 200) {
        final data = response.data['data'];

        // normalize into a list
        List<dynamic> rawList;
        if (data is List) {
          rawList = data;
        } else if (data is Map) {
          rawList = [data];
        } else {
          rawList = [];
        }

        final offerAndDeals = rawList
            .map((item) => CouponOfferModel.fromJson(item))
            .toList();

        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error couponOfferListMethod");
      return null;
    }
  }

  static Future<List<TopFlightRouteModel>?> topFlightRouteMethod() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.topFlightRouteApi;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final offerAndDeals = (response.data['data'] as List)
            .map((item) => TopFlightRouteModel.fromJson(item))
            .toList();
        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error topFlightRouteMethod");
      return null;
    }
  }

  static Future<List<TestimonialModel>?> testimonialMethod() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.testimonialApi;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final offerAndDeals = (response.data['data'] as List)
            .map((item) => TestimonialModel.fromJson(item))
            .toList();
        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error testimonialMethod");
      return null;
    }
  }

  static Future<List<FAQModel>?> faqMethod() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.faqApi;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final offerAndDeals = (response.data['data'] as List)
            .map((item) => FAQModel.fromJson(item))
            .toList();
        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error faqMethod");
      return null;
    }
  }

  static Future<List<TravelBlogModel>?> travelBlogMethod() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.travelBlogApi;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final offerAndDeals = (response.data['data'] as List)
            .map((item) => TravelBlogModel.fromJson(item))
            .toList();
        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error travelBlogMethod");
      return null;
    }
  }

  static Future<List<TravelBlogModel>?> travelBlogDetailsMethod() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.travelBlogDetailsApi;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final offerAndDeals = (response.data['data'] as List)
            .map((item) => TravelBlogModel.fromJson(item))
            .toList();
        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error travelBlogDetailsMethod");
      return null;
    }
  }

  static Future<List<WhyWithUsModel>?> whyWithUsMethodApi() async {
    try {
      final dioCommon = DioCommon();
      dioCommon.setUrl = Constant.whyWithUsApi;
      dioCommon.setMethod = "GET";
      final response = await dioCommon.response;
      if (response.statusCode == 200) {
        final offerAndDeals = (response.data['data'] as List)
            .map((item) => WhyWithUsModel.fromJson(item))
            .toList();
        return offerAndDeals;
      }
      return null;
    } catch (e) {
      getLog(e.toString(), "Error whyWithUsMethodApi");
      return null;
    }
  }
}
