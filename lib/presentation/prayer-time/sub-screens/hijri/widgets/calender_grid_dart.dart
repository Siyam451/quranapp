import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../providers/hijri_calender_provider.dart';

import 'calender_day_tile.dart';

class CalendarGrid extends StatelessWidget {
  const CalendarGrid({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<HijriCalendarProvider>();

    return GridView.builder(

      physics: const NeverScrollableScrollPhysics(),

      shrinkWrap: true,

      itemCount: provider.calendar.length,

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 7,

        childAspectRatio: .95,
      ),

      itemBuilder: (_, index) {

        final day = provider.calendar[index];

        final selected =
            provider.selectedDay == day;

        final today =

            DateTime.now().day ==
                int.parse(day.gregorianDate.split("-")[0]);

        final hasEvent =

            provider.nextEvent != null &&
                provider.nextEvent!.month ==
                    day.hijriMonth &&
                provider.nextEvent!.day ==
                    int.parse(day.hijriDay);

        return CalendarDayTile(

          day: day.hijriDay,

          isSelected: selected,

          isToday: today,

          hasEvent: hasEvent,

          onTap: () {

            provider.selectDay(day);
          },
        );
      },
    );
  }
}