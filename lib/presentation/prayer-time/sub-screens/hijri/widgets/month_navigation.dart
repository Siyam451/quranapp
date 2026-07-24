import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../providers/hijri_calender_provider.dart';


class MonthNavigation extends StatelessWidget {
  const MonthNavigation({super.key});

  @override
  Widget build(BuildContext context) {

    final provider =
    context.watch<HijriCalendarProvider>();

    return Row(

      children: [

        IconButton(

          onPressed:
          provider.previousMonth,

          icon: const Icon(
            Icons.chevron_left,
          ),
        ),

        Expanded(

          child: Center(

            child: Text(

              provider.currentHijriMonth,

              style: const TextStyle(

                fontWeight:
                FontWeight.bold,

                fontSize: 22,
              ),
            ),
          ),
        ),

        IconButton(

          onPressed:
          provider.nextMonth,

          icon: const Icon(
            Icons.chevron_right,
          ),
        ),
      ],
    );
  }
}