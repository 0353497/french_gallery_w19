import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TicketingPage extends StatefulWidget {
  const TicketingPage({super.key});

  @override
  State<TicketingPage> createState() => _TicketingPageState();
}

class _TicketingPageState extends State<TicketingPage> {
  late DateTime selectedDate;
  late DateTime displayedMonth;

  int generalAdmission = 2;
  int otherTickets = 1;

  @override
  void initState() {
    super.initState();
    displayedMonth = DateTime(2024, 9, 13);
    selectedDate = DateTime(2024, 9, 13);
  }

  bool isTuesday(DateTime date) {
    return date.weekday == 2;
  }

  bool isPastDate(DateTime date) {
    final today = DateTime(2024, 9, 13);
    return date.isBefore(today);
  }

  bool isSelectable(DateTime date) {
    return !isTuesday(date) && !isPastDate(date);
  }

  List<DateTime> getDaysInMonth(DateTime dateTime) {
    final lastDay = DateTime(dateTime.year, dateTime.month + 1, 0);
    final daysInMonth = lastDay.day;

    return List.generate(
      daysInMonth,
      (index) => DateTime(dateTime.year, dateTime.month, index + 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1c1c1c),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: Get.height * .3,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          "assets/module_c_am/media-files/images/museum.jpg",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment(0, -0.5),
                              end: Alignment(0, 1),
                              colors: [
                                Colors.black.withOpacity(0.6),
                                Colors.black.withOpacity(0.4),
                                Color(0xff1c1c1c),
                              ],
                              stops: [0.0, 0.4, 1.0],
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Official \n Ticketing Service",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "1. Date to visit",
                            style: TextStyle(
                              color: Color(0xffd29f1c),
                              fontSize: 20,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    displayedMonth = DateTime(
                                      displayedMonth.year,
                                      displayedMonth.month - 1,
                                    );
                                  });
                                },
                                icon: Icon(
                                  Icons.arrow_back_ios,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              Text(
                                DateFormat("MMMM yyyy").format(displayedMonth),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    displayedMonth = DateTime(
                                      displayedMonth.year,
                                      displayedMonth.month + 1,
                                    );
                                  });
                                },
                                icon: Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      _buildCalendarGrid(),
                      SizedBox(height: 24),
                      Text(
                        "2. Number of tickets",
                        style: TextStyle(
                          color: Color(0xffd29f1c),
                          fontSize: 20,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "General Admission",
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                "€22",
                                style: TextStyle(
                                  color: Color(0xffd29f1c),
                                  fontSize: 24,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 1,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              spacing: 12,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (generalAdmission > 0) {
                                        generalAdmission--;
                                      }
                                    });
                                  },
                                  icon: Icon(Icons.remove, color: Colors.white),
                                ),
                                Text(
                                  "$generalAdmission",
                                  style: TextStyle(color: Colors.white),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (generalAdmission < 9) {
                                        generalAdmission++;
                                      }
                                    });
                                  },
                                  icon: Icon(Icons.add, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 200,
                                child: Flexible(
                                  child: Text(
                                    "Under 18s, Under 26s residents of the EEA, Museum members, Professionals",
                                    style: TextStyle(color: Colors.white),
                                    softWrap: true,
                                  ),
                                ),
                              ),
                              Text(
                                "FREE",
                                style: TextStyle(
                                  color: Color(0xffd29f1c),
                                  fontSize: 24,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 1,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            child: Row(
                              spacing: 12,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (otherTickets > 0) {
                                        otherTickets--;
                                      }
                                    });
                                  },
                                  icon: Icon(Icons.remove, color: Colors.white),
                                ),
                                Text(
                                  "$otherTickets",
                                  style: TextStyle(color: Colors.white),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (otherTickets < 9) {
                                        otherTickets++;
                                      }
                                    });
                                  },
                                  icon: Icon(Icons.add, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 100,
              width: double.maxFinite,
              color: Color(0xffd29f1c),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Total: €44", style: TextStyle(fontSize: 24)),
                  ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color(0xff1c1c1c),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Checkout",
                      style: TextStyle(color: Color(0xffd29f1c)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final days = getDaysInMonth(displayedMonth);
    final firstDay = days.first;
    final firstDayOfWeek = firstDay.weekday - 1;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 7,
          shrinkWrap: true,
          childAspectRatio: 1,
          children: [
            for (int i = 0; i < 7; i++)
              Center(
                child: Text(
                  DateFormat("EEE").format(DateTime(2024, 1, 1 + i)),
                  style: TextStyle(
                    color: Color(0xffd8a91e),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 8),
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 7,
          shrinkWrap: true,
          childAspectRatio: 1,
          children: [
            for (int i = 0; i < firstDayOfWeek; i++) SizedBox(),
            for (DateTime day in days) _buildDateCell(day),
          ],
        ),
      ],
    );
  }

  Widget _buildDateCell(DateTime date) {
    final today = DateTime(2024, 9, 13);
    final isToday =
        date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;
    final isTuesdayDate = isTuesday(date);
    final isPast = isPastDate(date);
    final isSelectableDate = isSelectable(date);
    final isSelected =
        selectedDate.year == date.year &&
        selectedDate.month == date.month &&
        selectedDate.day == date.day;

    Color textColor;
    if (isTuesdayDate || isPast) {
      textColor = Colors.grey;
    } else if (isToday) {
      textColor = Color(0xffd29f1c);
    } else {
      textColor = Colors.white;
    }

    return GestureDetector(
      onTap: isSelectableDate
          ? () {
              setState(() {
                selectedDate = date;
              });
            }
          : null,
      child: Center(
        child: Container(
          decoration: isSelected && isSelectableDate
              ? BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Color(0xffd29f1c), width: 2),
                )
              : null,
          child: Center(
            child: Text(
              date.day.toString(),
              style: TextStyle(
                color: textColor,
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
