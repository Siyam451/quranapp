import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../providers/hijri_calender_provider.dart';

class MoonPhaseCard extends StatelessWidget {
  const MoonPhaseCard({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<HijriCalendarProvider>();

    final moon = provider.moonPhase;

    if (moon == null) {
      return const SizedBox();
    }

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        leading: Text(
          moon.emoji,
          style: const TextStyle(fontSize: 32),
        ),
        title: const Text(
          "Moon Phase",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(moon.name),
      ),
    );
  }
}