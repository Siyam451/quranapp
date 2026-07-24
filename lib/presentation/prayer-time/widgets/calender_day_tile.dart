import 'package:flutter/material.dart';

class CalendarDayTile extends StatelessWidget {
  final String day;
  final bool isSelected;
  final bool isToday;
  final bool hasEvent;
  final VoidCallback onTap;

  const CalendarDayTile({
    super.key,
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.hasEvent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    Color bgColor = Colors.transparent;
    Color textColor = Theme.of(context).textTheme.bodyLarge!.color!;

    if (isSelected) {
      bgColor = Colors.deepPurple;
      textColor = Colors.white;
    } else if (isToday) {
      bgColor = Colors.deepPurple.withOpacity(.15);
      textColor = Colors.deepPurple;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: isToday
              ? Border.all(
            color: Colors.deepPurple,
            width: 2,
          )
              : null,
        ),
        child: Stack(
          children: [

            Center(
              child: Text(
                day,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ),

            if (hasEvent)
              const Positioned(
                right: 6,
                top: 6,
                child: Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 14,
                ),
              )
          ],
        ),
      ),
    );
  }
}