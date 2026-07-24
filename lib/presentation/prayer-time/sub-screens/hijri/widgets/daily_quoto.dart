import 'dart:math';

import 'package:flutter/material.dart';

class DailyQuoteCard extends StatelessWidget {

  DailyQuoteCard({super.key});

  final List<String> quotes = [

    "Indeed, Allah is with the patient. (2:153)",

    "Verily, with hardship comes ease. (94:6)",

    "So remember Me; I will remember you. (2:152)",

    "And He found you lost and guided you. (93:7)",

    "The best among you are those who learn the Quran and teach it.",
  ];

  @override
  Widget build(BuildContext context) {

    final quote =
    quotes[DateTime.now().day % quotes.length];

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            const Row(
              children: [

                Icon(
                  Icons.format_quote,
                  color: Colors.deepPurple,
                ),

                SizedBox(width: 10),

                Text(
                  "Daily Quote",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Text(
              quote,
              style: const TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}