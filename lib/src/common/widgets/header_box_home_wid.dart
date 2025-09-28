import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ikotech/src/common/utils/colours.dart';
import 'package:ikotech/src/common/widgets/webview_wid.dart';
import 'package:ikotech/src/screens/bus_search_screen.dart';
import 'package:ikotech/src/screens/hotel_search_screen.dart';

import '../../screens/flight_search_screen.dart';
import '../../screens/holiday_search_screen.dart';
import '../utils/constant.dart';
import '../utils/functions.dart';

class HeaderBoxHomeWid extends StatelessWidget {
  final dynamic enabledItems;
  const HeaderBoxHomeWid({super.key, this.enabledItems});

  @override
  Widget build(BuildContext context) {
    final List<String> totalItems = List<String>.from(enabledItems);

    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: SizedBox(
        height: 140, // increased height
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: totalItems.map((key) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: _buildFancyFeatureTile(context, key),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildFancyFeatureTile(BuildContext context, String key) {
    return GestureDetector(
      onTap: () {
        if (key == "flight") {
          FunctionsUtils.showTravellerSheet(
            context,
            title: "Flight Search",
            widget: FlightSearchScreen(),
          );
        } else if (key == "hotel") {
          FunctionsUtils.showTravellerSheet(
            context,
            title: "Hotel Search",
            widget: HotelSearchScreen(),
          );
        } else if (key == "holiday") {
          FunctionsUtils.showTravellerSheet(
            context,
            title: "Exclusive Travel Deals",
            widget: HolidaySearchScreen(),
          );
        } else if (key == "bus") {
          FunctionsUtils.showTravellerSheet(
            context,
            title: "Book Bus with us",
            widget: BusesSearchScreen(),
          );
        } else if (key == "cab_enquiry") {
          onSearchHoliday(context, {"urlToUse": "${Constant.baseUrl}mob/cab"});
        } else if (key == "train") {
          onSearchHoliday(context, {
            "urlToUse": "${Constant.baseUrl}mob/train-enquiry",
          });
        } else if (key == "group_enquiry") {
          onSearchHoliday(context, {
            "urlToUse": "${Constant.baseUrl}mob/group-enquiry",
          });
        } else if (key == "visa") {
          onSearchHoliday(context, {"urlToUse": "${Constant.baseUrl}mob/visa"});
        }
      },
      child: Container(
        width: 130,
        height: 110,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.blue.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              spreadRadius: 2,
              offset: const Offset(4, 6), // soft shadow
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.blue.shade400, Colors.blue.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 1,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: _getIconForKey(key), // existing icon builder
            ),
            const SizedBox(height: 10),
            Text(
              _capitalize(key).toUpperCase(),
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onSearchHoliday(
    BuildContext context,
    Map<String, dynamic> request,
  ) async {
    final safeUrl = Uri.encodeFull(request['urlToUse']);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MyWebviewWidget(title: "", urlToUse: safeUrl),
      ),
    );
  }

  Widget getAssetOrIcon({
    required String assetPath,
    required IconData iconsFallback,
    double size = 33.0,
    Color? color,
  }) {
    return FutureBuilder<bool>(
      future: _assetExists(assetPath),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done &&
            snapshot.data == true) {
          return Image.asset(
            assetPath,
            width: size,
            height: size,
            // color: color,
          );
        }
        // Return fallback icon if not found or while loading
        return Icon(iconsFallback, size: size, color: color);
      },
    );
  }

  Future<bool> _assetExists(String assetPath) async {
    try {
      final byteData = await rootBundle.load(assetPath);
      return byteData.lengthInBytes > 0;
    } catch (_) {
      return false;
    }
  }

  Widget _getIconForKey(String key) {
    switch (key.toLowerCase()) {
      case 'flight':
        return getAssetOrIcon(
          assetPath: "assets/icons/flight.png",
          iconsFallback: Icons.flight,
          color: MyColors.blue,
        );
      case 'hotel':
        return getAssetOrIcon(
          assetPath: "assets/icons/hotel.png",
          iconsFallback: Icons.apartment,
          color: MyColors.blue,
        );
      case 'holiday':
        return getAssetOrIcon(
          assetPath: "assets/icons/holiday.png",
          iconsFallback: Icons.beach_access,
          color: MyColors.blue,
        );

      case 'bus':
        return getAssetOrIcon(
          assetPath: "assets/icons/bus.png",
          iconsFallback: Icons.directions_bus,
          color: MyColors.blue,
        );

      case 'cab_enquiry':
      case 'cab':
        return getAssetOrIcon(
          assetPath: "assets/icons/cab.png",
          iconsFallback: Icons.local_taxi,
          color: MyColors.blue,
        );
      case 'activity':
        return getAssetOrIcon(
          assetPath: "assets/icons/activity.png",
          iconsFallback: Icons.festival,
          color: MyColors.blue,
        );
      case 'train':
        return getAssetOrIcon(
          assetPath: "assets/icons/train.png",
          iconsFallback: Icons.train,
          color: MyColors.blue,
        );
      case 'group_enquiry':
        return getAssetOrIcon(
          assetPath: "assets/icons/groupenquiry.png",
          iconsFallback: Icons.group,
          color: MyColors.blue,
        );
      case 'visa':
        return getAssetOrIcon(
          assetPath: "assets/icons/visa.png",
          iconsFallback: Icons.security,
          color: MyColors.blue,
        );
      case 'umrah':
        return getAssetOrIcon(
          assetPath: "assets/icons/umrah.png",
          iconsFallback: Icons.mosque,
          color: MyColors.blue,
        );
      case 'cruise':
        return getAssetOrIcon(
          assetPath: "assets/icons/cruise.png",
          iconsFallback: Icons.directions_boat,
          color: MyColors.blue,
        );
      case 'newcarbooking':
        return getAssetOrIcon(
          assetPath: "assets/icons/cab.png",
          iconsFallback: Icons.directions_car,
          color: MyColors.blue,
        );
      case 'ssr':
        return getAssetOrIcon(
          assetPath: "assets/icons/visa.png",
          iconsFallback: Icons.event_seat,
          color: MyColors.blue,
        );
      default:
        return getAssetOrIcon(
          assetPath: "assets/icons/visa.png",
          iconsFallback: Icons.event_seat,
          color: MyColors.blue,
        ); // fallback icon
    }
  }

  String _capitalize(String text) {
    return text
        .replaceAll("_", " ")
        .split(" ")
        .map((word) {
          if (word.isEmpty) return "";
          return word[0].toUpperCase() + word.substring(1).toLowerCase();
        })
        .join(" ");
  }
}
