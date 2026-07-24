
import 'package:flutter/material.dart';

class WeekHeader extends StatelessWidget {
  const WeekHeader({super.key});

  @override
  Widget build(BuildContext context) {

    const days = [

      "Mon",

      "Tue",

      "Wed",

      "Thu",

      "Fri",

      "Sat",

      "Sun",
    ];

    return Row(

      children:

      days.map((e){

        return Expanded(

          child: Padding(

            padding:
            const EdgeInsets.symmetric(vertical:10),

            child: Center(

              child: Text(

                e,

                style: const TextStyle(

                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}