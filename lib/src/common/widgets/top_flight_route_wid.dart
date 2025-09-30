import 'package:flutter/material.dart';
import 'package:ikotech/src/common/utils/functions.dart';
import 'package:ikotech/src/common/widgets/webview_wid.dart';
import 'package:ikotech/src/data/model/HomeModel/top_flight_route_model.dart';
import 'package:intl/intl.dart';

import '../../screens/see_all_screen.dart';
import '../utils/colours.dart';
import '../utils/constant.dart';

// class TopFlightRouteWid extends StatelessWidget {
//   final List<TopFlightRouteModel> destination;

//   const TopFlightRouteWid({super.key, required this.destination});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Header
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "Top Flight Route",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: MyColors.black,
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => SeeAllScreen(
//                         title: "Top Flight Route",
//                         items: destination,
//                         itemBuilder: (offer) => FlightDealCard(deal: offer),
//                       ),
//                     ),
//                   );
//                 },
//                 child: Row(
//                   children: [
//                     Container(
//                       margin: EdgeInsets.all(6),
//                       child: Text(
//                         "See All",
//                         style: TextStyle(
//                           color: Colors.black,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     Image(
//                       image: AssetImage("assets/icons/seeAllIcon.png"),
//                       height: 14,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 12),
//         Column(
//           children: List.generate(
//             4,
//             (index) => Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: FlightDealCard(deal: destination[index]),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class FlightDealCard extends StatelessWidget {
//   final TopFlightRouteModel deal;

//   const FlightDealCard({super.key, required this.deal});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 90,
//       margin: const EdgeInsets.all(4),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
//       ),
//       child: Row(
//         children: [
//           // Airline logo substitute
//           Container(
//             width: 50,
//             height: 50,
//             decoration: BoxDecoration(
//               color: Colors.blueAccent,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: const Icon(Icons.flight_takeoff, color: Colors.white),
//           ),
//           const SizedBox(width: 16),

//           // From -> To
//           Expanded(
//             child: Row(
//               children: [
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       deal.departairport ?? "",
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: MyColors.black,
//                       ),
//                     ),
//                     Text(
//                       deal.departsector ?? "",
//                       style: const TextStyle(fontSize: 12, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(width: 8),
//                 const Icon(Icons.flight, color: MyColors.primaryColorOfApp, size: 24),
//                 const SizedBox(width: 8),
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       deal.arriveairport ?? "",
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: MyColors.black,

//                         fontSize: 16,
//                       ),
//                     ),
//                     Text(
//                       deal.arrivalsector ?? "",
//                       style: const TextStyle(fontSize: 12, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           // Price + button
//           Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               const Text(
//                 "Starting from",
//                 style: TextStyle(fontSize: 11, color: Colors.grey),
//               ),
//               Text(
//                 "₹${deal.price??"1999"}",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: MyColors.black,

//                   fontSize: 16,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               ElevatedButton(
//                 onPressed: () {
//                   String urlToUse =
//                       "${Constant.baseUrl}mob/flight-result?tripType=one-way&fromcitydesti=${deal.departairport}-${deal.departsector}&fromContry=${deal.departcountry}&tocitydesti=${deal.arriveairport}-${deal.arrivalsector}&toContry=${deal.arrivecountry}&journeyDateOne=${DateFormat("dd-MM-yyyy").format(DateTime.now().add(Duration(days: 15)))}&ADT=1&CHD=0&INF=0&travel_class=ECONOMY&pft=AC";
//                   getLog(urlToUse, "dealtopflight");
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) =>
//                           MyWebviewWidget(title: "", urlToUse: urlToUse), //
//                     ),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: MyColors.primaryColorOfApp,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 4,
//                   ),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   minimumSize: Size.zero,
//                   tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                 ),
//                 child: const Text(
//                   "Book Now",
//                   style: TextStyle(fontSize: 12, color: MyColors.white),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

class TopFlightRouteWid extends StatelessWidget {
  final List<TopFlightRouteModel> destination;

  const TopFlightRouteWid({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Top Flight Route",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: MyColors.black,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SeeAllScreen(
                        title: "Top Flight Route",
                        items: destination,
                        itemBuilder: (offer) => FlightDealCard(deal: offer),
                      ),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.all(6),
                      child: const Text(
                        "See All",
                        style: TextStyle(
                          color: MyColors.blue,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    const Image(
                      color: MyColors.primaryColorOfApp,
                      image: AssetImage("assets/icons/seeAllIcon.png"),
                      height: 14,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Horizontal Scroll List
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: destination.length,
            itemBuilder: (context, index) {
              return FlightDealCard(deal: destination[index]);
            },
          ),
        ),
      ],
    );
  }
}

class FlightDealCard extends StatelessWidget {
  final TopFlightRouteModel deal;

  const FlightDealCard({super.key, required this.deal});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.55,
      margin: EdgeInsets.only(
        right: 4
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: MyColors.white,
        borderRadius: BorderRadius.circular(16),
        /*boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],*/
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date
          Text(
            DateFormat(
              "yyyy-MM-dd",
            ).format(DateTime.now().add(const Duration(days: 15))),
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          // Route
          Row(
            children: [
              Container(
                margin: const EdgeInsets.only(right: 10, bottom: 8),
                color: MyColors.primaryColorOfApp,
                height: 55,
                width: 2,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    deal.departairport ?? "",
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    deal.arriveairport ?? "",
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const Spacer(),

          // Price
          const Text(
            "Starting from",
            style: TextStyle(color: Colors.black54, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                "₹${deal.price ?? "1999"}",
                style: const TextStyle(
                  color: MyColors.primaryColorOfApp,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  String urlToUse =
                      "${Constant.baseUrl}mob/flight-result?tripType=one-way&fromcitydesti=${deal.departairport}-${deal.departsector}&fromContry=${deal.departcountry}&tocitydesti=${deal.arriveairport}-${deal.arrivalsector}&toContry=${deal.arrivecountry}&journeyDateOne=${DateFormat("dd-MM-yyyy").format(DateTime.now().add(Duration(days: 15)))}&ADT=1&CHD=0&INF=0&travel_class=ECONOMY&pft=AC";
                  getLog(urlToUse, "dealtopflight");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          MyWebviewWidget(title: "", urlToUse: urlToUse), //
                    ),
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: MyColors.primaryColorOfApp,
                  ),
                  child: Text(
                    "Book",
                    style: TextStyle(
                      color: MyColors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
