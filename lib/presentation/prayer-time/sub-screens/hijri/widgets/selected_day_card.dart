import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../providers/hijri_calender_provider.dart';

class SelectedDayCard extends StatelessWidget {
  const SelectedDayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HijriCalendarProvider>();

    final day = provider.selectedDay;

    if (day == null) {
      return const SizedBox();
    }

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),

        gradient: const LinearGradient(
          colors: [
            Color(0xff7B1FA2),
            Color(0xff512DA8),
          ],
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(.30),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Row(
            children: [

              Icon(
                Icons.event_available,
                color: Colors.white,
              ),

              SizedBox(width: 10),

              Text(
                "Selected Date",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            "${day.hijriDay} ${day.hijriMonth}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            "${day.hijriYear} AH",
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),

          const Divider(
            color: Colors.white24,
            height: 30,
          ),

          Row(
            children: [

              const Icon(
                Icons.calendar_today,
                color: Colors.white70,
                size: 18,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  day.gregorianDate,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [

              const Icon(
                Icons.today,
                color: Colors.white70,
                size: 18,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  day.weekday,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),

          if (provider.nextEvent != null) ...[

            const Divider(
              color: Colors.white24,
              height: 30,
            ),

            Row(
              children: [

                Text(
                  provider.nextEvent!.icon,
                  style: const TextStyle(fontSize: 28),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [

                      Text(
                        provider.nextEvent!.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),

                      Text(
                        "${provider.daysRemaining} day(s) remaining",
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }
}