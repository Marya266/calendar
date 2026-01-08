import 'package:flutter/material.dart';

void main() {
  runApp(const CalendarApp());
}

class CalendarApp extends StatelessWidget {
  const CalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calendar',
      home: const CalendarPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime today = DateTime.now();
  late DateTime currentMonth;

  @override
  void initState() {
    super.initState();
    currentMonth = DateTime(today.year, today.month);
  }

  int daysInMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0).day;
  }

  int firstWeekday(DateTime date) {
    return DateTime(date.year, date.month, 1).weekday;
  }

  bool isToday(int day) {
    return today.year == currentMonth.year &&
        today.month == currentMonth.month &&
        today.day == day;
  }

  void nextMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
    });
  }

  void prevMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
    });
  }

  void goToToday() {
    setState(() {
      currentMonth = DateTime(today.year, today.month);
    });
  }

  @override
  Widget build(BuildContext context) {
    final days = daysInMonth(currentMonth);
    final firstDay = firstWeekday(currentMonth);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Заголовок месяца
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    icon: const Icon(Icons.arrow_left),
                    onPressed: prevMonth),
                Text(
                  '${currentMonth.month}.${currentMonth.year}',
                  style: const TextStyle(fontSize: 20),
                ),
                IconButton(
                    icon: const Icon(Icons.arrow_right),
                    onPressed: nextMonth),
              ],
            ),
          ),

          // Кнопка "Сегодня"
          if (currentMonth.month != today.month ||
              currentMonth.year != today.year)
            TextButton(
              onPressed: goToToday,
              child: const Text('Вернуться к текущему месяцу'),
            ),

          // Дни недели
          const Row(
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

          const SizedBox(height: 10),

          // Календарь
          Expanded(
            child: GridView.builder(
              itemCount: days + firstDay - 1,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
              ),
              itemBuilder: (context, index) {
                if (index < firstDay - 1) {
                  return const SizedBox();
                }
                final day = index - firstDay + 2;

                return Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: isToday(day)
                        ? Colors.blueAccent
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      '$day',
                      style: TextStyle(
                        color:
                            isToday(day) ? Colors.white : Colors.black,
                        fontWeight: isToday(day)
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
