import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/hijri_calender_provider.dart';

class MonthProgressCard extends StatelessWidget {
  const MonthProgressCard({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<HijriCalendarProvider>();

    final percent =
    (provider.monthProgress * 100).toStringAsFixed(0);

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

            const Text(
              "Month Progress",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 15),

            LinearProgressIndicator(
              value: provider.monthProgress,
              minHeight: 10,
              borderRadius: BorderRadius.circular(20),
            ),

            const SizedBox(height: 10),

            Text("$percent%"),
          ],
        ),
      ),
    );
  }
}