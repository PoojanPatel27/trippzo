import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:trippzo/Common/Widgets/Custom_button.dart';

class SelectDate extends StatefulWidget {

  final DateTime? initialStart;
  final DateTime? initialEnd;

  const SelectDate({
    super.key,
    this.initialStart,
    this.initialEnd,
  });

  @override
  State<SelectDate> createState() => _SelectDateState();
}

class _SelectDateState extends State<SelectDate> {
  DateTime baseMonth = DateTime.now();

  DateTime? startDate;
  DateTime? endDate;

  void onDateTap(DateTime date) {
    setState(() {
      if (startDate == null || (startDate != null && endDate != null)) {
        startDate = date;
        endDate = null;
      } else if (date.isBefore(startDate!)) {
        startDate = date;
      } else {
        endDate = date;
      }
    });
  }

  bool isSame(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool isStart(DateTime d) => startDate != null && isSame(d, startDate!);
  bool isEnd(DateTime d) => endDate != null && isSame(d, endDate!);

  bool isInRange(DateTime d) {
    if (startDate == null || endDate == null) return false;
    return d.isAfter(startDate!) && d.isBefore(endDate!);
  }

  String formatDate(DateTime? date) {
    if (date == null) return "--";
    return DateFormat("EE dd/MM/yyyy").format(date);
  }

  void nextMonth() {
    setState(() {
      baseMonth = DateTime(baseMonth.year, baseMonth.month + 1);
    });
  }

  void prevMonth() {
    setState(() {
      baseMonth = DateTime(baseMonth.year, baseMonth.month - 1);
    });
  }

  List<DateTime> generateMonth(DateTime month) {
    final first = DateTime(month.year, month.month, 1);
    final last = DateTime(month.year, month.month + 1, 0);

    int startOffset = first.weekday % 7;

    List<DateTime> days = [];

    for (int i = 0; i < startOffset; i++) {
      days.add(DateTime(0)); // empty
    }

    for (int i = 1; i <= last.day; i++) {
      days.add(DateTime(month.year, month.month, i));
    }

    return days;
  }

  @override
  void initState() {
    super.initState();

    startDate = widget.initialStart;
    endDate = widget.initialEnd;

    // 🔥 Set calendar to selected month if exists
    if (startDate != null) {
      baseMonth = DateTime(startDate!.year, startDate!.month);
    }
  }

  @override
  Widget build(BuildContext context) {
    DateTime secondMonth =
    DateTime(baseMonth.year, baseMonth.month + 1);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 🔽 Scroll
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back
                      InkWell(
                        onTap: (){
                          Navigator.pop(context);
                        },
                        child: Row(
                          children: const [
                            Icon(Icons.arrow_back, size: 20),
                            SizedBox(width: 8),
                            Text("Back"),
                          ],
                        ),
                      ),

                      const SizedBox(height: 15),

                      // 🔵 FIRST MONTH
                      buildMonthHeader(baseMonth),
                      buildWeekDays(),
                      buildCalendar(generateMonth(baseMonth)),

                      const SizedBox(height: 20),

                      // 🔵 SECOND MONTH
                      buildMonthHeader(secondMonth),
                      buildWeekDays(),
                      buildCalendar(generateMonth(secondMonth)),
                    ],
                  ),
                ),
              ),
            ),

            // 🔽 Bottom
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: buildDateBox(
                              "Departure", formatDate(startDate))),
                      SizedBox(width: 10),
                      Expanded(
                          child:
                          buildDateBox("Return", formatDate(endDate))),
                    ],
                  ),
                  SizedBox(height: 15),
                  CustomButton(
                    text: "Okay",
                    onPressed: () {
                      Navigator.pop(context, {
                        "start": startDate,
                        "end": endDate,
                      });
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // 🔷 HEADER WITH NAVIGATION
  Widget buildMonthHeader(DateTime month) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: prevMonth,
              icon: Icon(Icons.chevron_left),
            ),
            Text(DateFormat("MMM").format(month)),
            IconButton(
              onPressed: nextMonth,
              icon: Icon(Icons.chevron_right),
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              onPressed: prevMonth,
              icon: Icon(Icons.chevron_left),
            ),
            Text(DateFormat("yyyy").format(month)),
            IconButton(
              onPressed: nextMonth,
              icon: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildWeekDays() {
    List<String> days = ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days
          .map((e) => Expanded(child: Center(child: Text(e))))
          .toList(),
    );
  }

  Widget buildCalendar(List<DateTime> dates) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: dates.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 8,
        crossAxisSpacing: 4,
      ),
      itemBuilder: (context, index) {
        DateTime date = dates[index];

        if (date.year == 0) return SizedBox();

        return GestureDetector(
          onTap: () => onDateTap(date),
          child: Container(
            decoration: BoxDecoration(
              color: isInRange(date)
                  ? Color(0xFFBFE7F3)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: (isStart(date) || isEnd(date))
                      ? Color(0xFF0F8FB0)
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    "${date.day}",
                    style: TextStyle(
                      color: (isStart(date) || isEnd(date))
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildDateBox(String title, String date) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFF2FA8CC)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(title, style: TextStyle(fontSize: 12)),
          SizedBox(height: 4),
          Text(date),
        ],
      ),
    );
  }
}