import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/hijri_calender_provider.dart';
import '../widgets/calender_grid_dart.dart';
import '../widgets/daily_quoto.dart';
import '../widgets/event_card.dart';
import '../widgets/month_navigation.dart';
import '../widgets/month_progress_card.dart';
import '../widgets/moon_phase_card.dart';
import '../widgets/reminder_card.dart';
import '../widgets/selected_day_card.dart';
import '../widgets/week_header.dart';


class FullHijriCalendarScreen extends StatelessWidget {
  const FullHijriCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hijri Calendar"),
        backgroundColor: Colors.purple,
      ),

      body: Consumer<HijriCalendarProvider>(
        builder: (context, provider, child) {

          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (provider.error != null) {
            return Center(
              child: Text(provider.error!),
            );
          }

          return SingleChildScrollView(

            padding: const EdgeInsets.all(16),

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const MonthNavigation(),

                const SizedBox(height: 15),

                const WeekHeader(),

                const SizedBox(height: 10),

                const CalendarGrid(),

                const SizedBox(height: 25),

                const SelectedDayCard(),

                const SizedBox(height: 15),

                const MoonPhaseCard(),

                const SizedBox(height: 15),

                const EventCard(),

                const SizedBox(height: 15),

                const MonthProgressCard(),

                const SizedBox(height: 15),

                const ReminderCard(),

                const SizedBox(height: 15),

                DailyQuoteCard(),

                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }
}