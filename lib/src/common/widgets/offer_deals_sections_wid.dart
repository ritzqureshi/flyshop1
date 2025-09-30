import 'package:flutter/material.dart';
import 'package:ikotech/src/common/utils/colours.dart';

import '../../data/model/HomeModel/offer_deal_model.dart';
import '../../screens/see_all_screen.dart';
import '../utils/functions.dart';

class OffersDealsWidget extends StatefulWidget {
  final List<OfferModel> offers;

  const OffersDealsWidget({super.key, required this.offers});

  @override
  State<OffersDealsWidget> createState() => _OffersDealsWidgetState();
}

class _OffersDealsWidgetState extends State<OffersDealsWidget> {
  String selectingOffer = '';
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<String> categories = [];
    Set<String> uniqueCategories = {};

    // build categories
    for (var item in widget.offers) {
      final category = item.category ?? "";
      if (category.isNotEmpty && !uniqueCategories.contains(category)) {
        uniqueCategories.add(category);
        categories.add(category);
      }
    }

    categories.insert(0, "All");

    // set current selected category safely
    if (selectedIndex >= categories.length) {
      selectedIndex = 0;
    }
    selectingOffer = categories[selectedIndex];

    final filteredOffers = categories[selectedIndex] == "All"
        ? widget.offers.where((offer) => offer.category != "Popup").toList()
        : widget.offers
              .where(
                (offer) =>
                    offer.category == selectingOffer &&
                    offer.category != "Popup",
              )
              .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Offers & Deals",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              GestureDetector(
                onTap: () {
                  final filteredOffers = widget.offers
                      .where((offer) => offer.category != "Popup")
                      .toList();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SeeAllScreen(
                        title: "All Offers & Deals",
                        items: filteredOffers,
                        itemBuilder: (offer) => OfferCard(offer: offer),
                      ),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Container(
                      margin: EdgeInsets.all(6),
                      child: Text(
                        "See All",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Image(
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
        const SizedBox(height: 12),

        // Category Tabs
        SizedBox(
          height: 44,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 4),
            itemBuilder: (context, index) {
              final selected = selectedIndex == index;
              return categories[index] != "Popup"
                  ? GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        getLog(selectingOffer, "title");
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        decoration: BoxDecoration(
                          color: selected
                              ? MyColors.primaryColorOfApp
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            color: selected ? Colors.white : Colors.black87,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    )
                  : SizedBox.shrink();
            },
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 464,
          child: filteredOffers.isEmpty
              ? const Center(
                  child: Text(
                    "No offers available",
                    style: TextStyle(color: MyColors.black),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: filteredOffers.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final offer = filteredOffers[index];
                    return OfferCard(offer: offer);
                  },
                ),
        ),
      ],
    );
  }
}

// class OfferCard extends StatelessWidget {
//   final OfferModel offer;

//   const OfferCard({super.key, required this.offer});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 250,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         color: Colors.white,
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Image + Icon
//           Stack(
//             children: [
//               Container(
//                 height: 200,
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.vertical(
//                     top: Radius.circular(18),
//                     bottom: Radius.circular(18),
//                   ),
//                   child: FunctionsUtils.buildCachedImage(
//                     offer.image ?? "",
//                     fit: BoxFit.fill,
//                     width: double.infinity,
//                     height: 140,
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 10,
//                 right: 10,
//                 child: CircleAvatar(
//                   radius: 16,
//                   backgroundColor: Colors.white,
//                   child: Icon(
//                     offer.category == "Flight" ? Icons.flight : Icons.hotel,
//                     size: 18,
//                     color: Colors.amber,
//                   ),
//                 ),
//               ),
//             ],
//           ),

//           // Content
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   offer.name ?? "",
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 18,
//                     color: MyColors.black,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   offer.description ?? "",
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(fontSize: 12, color: MyColors.black),
//                 ),
//                 const SizedBox(height: 8),
//                 // const Row(
//                 //   children: [
//                 //     Text("View More Details", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
//                 //     Icon(Icons.arrow_right, size: 18)
//                 //   ],
//                 // ),
//                 const SizedBox(height: 12),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     Text(
//                       "Use Code",
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: MyColors.black,
//                       ),
//                     ),
//                     Container(
//                       width: 150,
//                       padding: const EdgeInsets.symmetric(vertical: 8),
//                       decoration: BoxDecoration(
//                         color: MyColors.primaryColorOfApp,
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//                       child: const Center(
//                         child: Text(
//                           "NEWDAYGO",
//                           style: TextStyle(
//                             color: MyColors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class OfferCard extends StatelessWidget {
  final OfferModel offer;

  const OfferCard({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            blurRadius: 2,
            spreadRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image + Badge Icon
          Stack(
            children: [
              Container(
                height: 294,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: FunctionsUtils.buildCachedImage(
                  offer.image ?? "",
                  fit: BoxFit.contain,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 6,
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    offer.category == "Flight"
                        ? Icons.flight_takeoff
                        : Icons.hotel,
                    size: 20,
                    color: MyColors.primaryColorOfApp,
                  ),
                ),
              ),
            ],
          ),

          // Content
          Container(
            padding: const EdgeInsets.all(8),
            height: 140,
            width: MediaQuery.of(context).size.width - 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  offer.name ?? "Best Bookings",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  offer.description ?? "...",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade700,
                  ),
                ),
                // const SizedBox(height: 16),
                Spacer(),
                // Coupon code section
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200, width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Use Code",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: MyColors.black,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              MyColors.primaryColorOfApp,
                              MyColors.primaryColorOfApp.withOpacity(0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: MyColors.primaryColorOfApp.withOpacity(
                                0.4,
                              ),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Text(
                          "NEWDAYGO",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
