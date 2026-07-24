import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../providers/hijri_calender_provider.dart';

class CalendarHeader extends StatelessWidget {
  const CalendarHeader({super.key});

  @override
  Widget build(BuildContext context) {

    final provider =
    context.watch<HijriCalendarProvider>();

    final day =
        provider.selectedDay;

    return Container(

      width: double.infinity,

      padding: const EdgeInsets.all(25),

      decoration: BoxDecoration(

        borderRadius:
        BorderRadius.circular(30),

        gradient: const LinearGradient(

          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: [

            Color(0xff7B1FA2),

            Color(0xff512DA8),
          ],
        ),

        boxShadow: [

          BoxShadow(
            color: Colors.deepPurple.withOpacity(.30),
            blurRadius: 20,
            offset: const Offset(0,10),
          )
        ],
      ),

      child: Column(

        children: [

          const Text(
            "🌙",
            style: TextStyle(fontSize: 42),
          ),

          const SizedBox(height: 15),

          Text(
            provider.currentHijriMonth,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          if(day!=null)

            Text(

              "${day.weekday} • ${day.gregorianDate}",

              style: const TextStyle(
                color: Colors.white70,
              ),
            ),

          const SizedBox(height:20),

          Row(

            children: [

              Expanded(

                child: ElevatedButton.icon(

                  onPressed:
                  provider.previousMonth,

                  icon:
                  const Icon(Icons.chevron_left),

                  label:
                  const Text("Previous"),

                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    Colors.white,

                    foregroundColor:
                    Colors.deepPurple,

                    shape:
                    RoundedRectangleBorder(

                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(width:15),

              Expanded(

                child: ElevatedButton.icon(

                  onPressed:
                  provider.nextMonth,

                  icon:
                  const Icon(Icons.chevron_right),

                  label:
                  const Text("Next"),

                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    Colors.white,

                    foregroundColor:
                    Colors.deepPurple,

                    shape:
                    RoundedRectangleBorder(

                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}