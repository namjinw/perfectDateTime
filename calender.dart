import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _index = 0;

  DateTime time = DateTime.now();

  @override
  void initState() {
    print(time.weekday + 6);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.yellowAccent,
          title: Text('커스텀 캘린더 일정 앱'),
        ),
        backgroundColor: Colors.white,
        body: IndexedStack(index: _index, children: [addFirst(), addHome()]),
      ),
    );
  }

  Widget addFirst() => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {
            _index = 1;
            setState(() => {});
          },
          icon: Icon(Icons.add_outlined, size: 50),
        ),
        Text('날씨 추가 하러가기!'),
      ],
    ),
  );

  Widget addHome() {
    return Column(children: [timeTitle(), SizedBox(height: 20), weekTitle()]);
  }

  Widget timeTitle() {
    String formatTiem = '${time.year.toString()}.${time.month.toString()}';

    return Row(
      children: [
        IconButton(
          onPressed: () {
            time = DateTime(time.year, time.month - 1, 1);
            setState(() => {});
          },
          icon: Icon(Icons.chevron_left),
        ),
        Text(formatTiem),
        IconButton(
          onPressed: () {
            time = DateTime(time.year, time.month + 1, 1);
            setState(() => {});
          },
          icon: Icon(Icons.chevron_right),
        ),
      ],
    );
  }

  Widget weekTitle() {
    int diff = time.weekday % 7;
    DateTime sunday = time.subtract(Duration(days: diff)); // 어쨌든 일요일을 구함

    List<DateTime> week = List.generate(7, (index) {
      DateTime day = sunday.add(Duration(days: index));
      return day;
    }).toList();

    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: week.map((day) {
          Color weekColor(DateTime day) {
            if (day.weekday % 7 == 0) return Colors.blueAccent;
            if (day.weekday % 7 == 1) return Colors.redAccent;
            return Colors.black;
          }

          return Column(
            children: [
              Text(
                ['일', '월', '화', '수', '목', '금', '토'][day.weekday % 7],
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: weekColor(day),
                ),
              ),
              Text(
                '${day.day}',
                style: TextStyle(
                  fontSize: 18,
                  color: day.month != time.month ? Colors.grey : weekColor(day),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
