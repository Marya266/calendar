import 'package:flutter/material.dart';
import '../widgets/calendar_grid.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  final DateTime today = DateTime.now();
  late DateTime currentMonth;

  @override
  void initState() {
    super.initState();
    currentMonth = DateTime(today.year, today.month);
  }

  void nextMonth() {
    setState(() {
      currentMonth =
          DateTime(currentMonth.year, currentMonth.month + 1);
    });
  }

  void prevMonth() {
    setState(() {
      currentMonth =
          DateTime(currentMonth.year, currentMonth.month - 1);
    });
  }

  void goToToday() {
    setState(() {
      currentMonth = DateTime(today.year, today.month);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isCurrentMonth =
        currentMonth.year == today.year &&
        currentMonth.month == today.month;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Переключение месяца
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: prevMonth,
                ),
                Text(
                  '${currentMonth.month}.${currentMonth.year}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: nextMonth,
                ),
              ],
            ),
          ),

          if (!isCurrentMonth)
            TextButton(
              onPressed: goToToday,
              child: const Text('Вернуться к текущему месяцу'),
            ),

          // Дни недели
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('Пн'),
                Text('Вт'),
                Text('Ср'),
                Text('Чт'),
                Text('Пт'),
                Text('Сб'),
                Text('Вс'),
              ],
            ),
          ),

          // Календарь
          Expanded(
            child: CalendarGrid(
              month: currentMonth,
              today: today,
            ),
          ),
        ],
      ),
    );
  }
}
