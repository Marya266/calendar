import 'package:flutter/material.dart';

class CalendarGrid extends StatelessWidget {
  final DateTime month;
  final DateTime today;

  const CalendarGrid({
    super.key,
    required this.month,
    required this.today,
  });

  int daysInMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0).day;
  }

  int firstWeekday(DateTime date) {
    return DateTime(date.year, date.month, 1).weekday;
  }

  bool isToday(DateTime date) {
    return date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;
  }

  @override
  Widget build(BuildContext context) {
    final totalDays = daysInMonth(month);
    final startWeekday = firstWeekday(month);

    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
      ),
      itemCount: totalDays + startWeekday - 1,
      itemBuilder: (context, index) {
        if (index < startWeekday - 1) {
          return const SizedBox();
        }

        final day = index - startWeekday + 2;
        final date = DateTime(month.year, month.month, day);

        return Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isToday(date)
                ? Colors.indigo
                : Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 3,
              ),
            ],
          ),
          child: Center(
            child: Text(
              '$day',
              style: TextStyle(
                color:
                    isToday(date) ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}
