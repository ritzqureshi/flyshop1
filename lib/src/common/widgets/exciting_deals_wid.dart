import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:ikotech/src/data/model/HomeModel/why_with_us_model.dart';

import '../../screens/see_all_screen.dart';
import '../utils/colours.dart';
import '../utils/functions.dart';

class WhyWithUsWid extends StatelessWidget {
  final List<WhyWithUsModel> offers;

  const WhyWithUsWid({super.key, required this.offers});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "Why with us ?",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: MyColors.black,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SeeAllScreen(
                        title: "Why With Us",
                        items: offers,
                        itemBuilder: (offer) => ExcitingDealsCard(offer: offer),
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
                          color: MyColors.blue,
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
        const SizedBox(height: 8),
        CarouselSlider.builder(
          itemCount: offers.length,
          itemBuilder: (context, index, realIdx) {
            final offer = offers[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ExcitingDealsCard(offer: offer),
            );
          },
          options: CarouselOptions(
            height: 100,
            autoPlay: true,
            viewportFraction: 1.0,
            enlargeCenterPage: false,
            onPageChanged: (index, reason) {},
          ),
        ),
      ],
    );
  }
}

// class ExcitingDealsCard extends StatelessWidget {
//   final WhyWithUsModel? offer;

//   const ExcitingDealsCard({super.key, this.offer});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: const [
//           BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
//         ],
//       ),
//       child: Row(
//         children: [
//           // Left Image
//           Padding(
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
//             child: ClipRRect(
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(20),
//                 bottomLeft: Radius.circular(20),
//               ),
//               child: FunctionsUtils.buildCachedImage(
//                 offer?.icon ?? "",
//                 width: 80,
//                 fit: BoxFit.cover, // height: double.infinity,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           // Text Content
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     offer?.heading ?? "",
//                     style: const TextStyle(
//                       fontSize: 18,
//                       color: MyColors.black,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Expanded(
//                     child: Text(
//                       overflow: TextOverflow.ellipsis,
//                       maxLines: 5,
//                       offer?.contents ?? "",
//                       style: const TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // Star Icon
//         ],
//       ),
//     );
//   }
// }

class ExcitingDealsCard extends StatelessWidget {
  final WhyWithUsModel? offer;

  const ExcitingDealsCard({super.key, this.offer});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        /*gradient: LinearGradient(
          colors: [Colors.white, Colors.grey.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),*/
        borderRadius: BorderRadius.circular(22),
        /*boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],*/
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Icon/Image inside floating circle
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  MyColors.primaryColorOfApp.withOpacity(0.9),
                  MyColors.primaryColorOfApp.withOpacity(0.7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: MyColors.primaryColorOfApp.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: ClipOval(
              child: FunctionsUtils.buildCachedImage(
                offer?.icon ?? "",
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 8),
          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  offer?.heading ?? "",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: MyColors.black,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  offer?.contents ?? "",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8),
          // Decorative arrow
          IconButton(
            onPressed: (){},
            icon: Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: MyColors.primaryColorOfApp.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}
