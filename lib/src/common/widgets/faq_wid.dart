import 'package:flutter/material.dart';
import 'package:ikotech/src/common/utils/colours.dart';
import 'package:ikotech/src/common/utils/functions.dart';

import '../../data/model/HomeModel/faq_model.dart';

class FrequentlyAskQuestion extends StatefulWidget {
  final List<FAQModel> dataa;

  const FrequentlyAskQuestion({super.key, required this.dataa});

  @override
  State<FrequentlyAskQuestion> createState() => _FrequentlyAskQuestionState();
}

class _FrequentlyAskQuestionState extends State<FrequentlyAskQuestion> {
  String selectingQuest = '';
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<String> categories = [];
    Set<String> uniqueCategories = {};

    for (var item in widget.dataa) {
      final category = (item.category ?? "").trim();
      getLog(item.agentId, "categorycategory");
      if (category.isNotEmpty && uniqueCategories.add(category)) {
        categories.add(category);
      }
    }

    // optional: keep track of selected category, but not filtering
    if (categories.isNotEmpty) {
      if (selectedIndex >= categories.length) {
        selectedIndex = 0;
      }
      selectingQuest = categories[selectedIndex];
    } else {
      selectingQuest = "";
      selectedIndex = 0;
    }

    // 👇 show all questions, no filtering
    final filteredQuestion = widget.dataa;
    return Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: MyColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(3, 6),
          ),
        ],
        // border: Border.all(color: Colors.black),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child:  Text(
                      "Frequently Asked Questions",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ],
              ),
            ),

            // // Category Tabs
            // SizedBox(
            //   height: 44,
            //   child: ListView.separated(
            //     padding: const EdgeInsets.symmetric(horizontal: 16),
            //     scrollDirection: Axis.horizontal,
            //     itemCount: categories.length,
            //     separatorBuilder: (_, __) => const SizedBox(width: 10),
            //     itemBuilder: (context, index) {
            //       final selected = selectedIndex == index;
            //       return GestureDetector(
            //         onTap: () {
            //           setState(() {
            //             selectedIndex = index;
            //           });
            //         },
            //         child: Container(
            //           padding: const EdgeInsets.symmetric(horizontal: 20),
            //           decoration: BoxDecoration(
            //             color: selected ? Colors.amber : Colors.grey.shade100,
            //             borderRadius: BorderRadius.circular(22),
            //           ),
            //           alignment: Alignment.center,
            //           child: Text(
            //             categories[index],
            //             style: TextStyle(
            //               color: selected ? Colors.white : Colors.black87,
            //               fontWeight: FontWeight.w600,
            //             ),
            //           ),
            //         ),
            //       );
            //     },
            //   ),
            // ),
            const SizedBox(height: 8),

            // Offers Horizontal Scroll
            Column(
              children: List.generate(
                filteredQuestion.length,
                (index) => FAQCard(faq: filteredQuestion[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FAQCard extends StatelessWidget {
  final FAQModel faq;

  const FAQCard({super.key, required this.faq});

  @override
  Widget build(BuildContext context) {
    return faq.question != ''
        ? ExpansionTile(
            title: Text(
              faq.question ?? "",
              style: Theme.of(context).textTheme.titleSmall,
            ),
            subtitle: Text(
              faq.category ?? "",
              style: const TextStyle(color: Colors.grey),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  faq.answer ?? "",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ],
          )
        : SizedBox.shrink();
  }
}
