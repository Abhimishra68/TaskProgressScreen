import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ScheduleTimeScreen extends StatefulWidget {
  const ScheduleTimeScreen({Key? key}) : super(key: key);

  @override
  State<ScheduleTimeScreen> createState() => _ScheduleTimeScreenState();
}

class _ScheduleTimeScreenState extends State<ScheduleTimeScreen> {
  late DateTime selectedDate;
  String selectedDuration = '2 Hours';
  late DateTime displayedMonth;

  @override
  void initState() {
    super.initState();
    selectedDate = DateTime(2021, 11, 16);
    displayedMonth = DateTime(2021, 11, 1);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A1A3E),
            const Color(0xFF2D2660),
            const Color(0xFF3D2B6E),
          ],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with back button
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6B9D),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Text(
                      'Schedule Time',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // Duration selection card
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2550).withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF3D3A5C),
                      width: 1,
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Select Duration of meeting',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const Text(
                            '🕐',
                            style: TextStyle(fontSize: 24),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFFF6B9D),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 12,
                        ),
                        child: DropdownButton<String>(
                          value: selectedDuration,
                          isExpanded: true,
                          dropdownColor: const Color(0xFF2A2550),
                          underline: const SizedBox(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          items: [
                            '1 Hour',
                            '2 Hours',
                            '3 Hours',
                            '4 Hours',
                          ].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedDuration = newValue ?? '2 Hours';
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // Calendar section
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2550).withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF3D3A5C),
                      width: 1,
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Month navigation
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.chevron_left,
                              color: Color(0xFFFFB84D),
                            ),
                            onPressed: () {
                              setState(() {
                                displayedMonth = DateTime(
                                  displayedMonth.year,
                                  displayedMonth.month - 1,
                                );
                              });
                            },
                          ),
                          Text(
                            DateFormat('MMM yyyy').format(displayedMonth),
                            style: const TextStyle(
                              color: Color(0xFFFFB84D),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.chevron_right,
                              color: Color(0xFFFFB84D),
                            ),
                            onPressed: () {
                              setState(() {
                                displayedMonth = DateTime(
                                  displayedMonth.year,
                                  displayedMonth.month + 1,
                                );
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      // Weekday headers
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: ['S', 'M', 'T', 'W', 'T', 'F', 'S']
                            .map((day) => Text(
                                  day,
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 12,
                                  ),
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 10),

                      // Calendar grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 5,
                          crossAxisSpacing: 5,
                        ),
                        itemCount: 35,
                        itemBuilder: (context, index) {
                          int firstWeekday = DateTime(
                            displayedMonth.year,
                            displayedMonth.month,
                            1,
                          ).weekday;
                          int daysInMonth = DateTime(
                            displayedMonth.year,
                            displayedMonth.month + 1,
                            0,
                          ).day;

                          int dayNum = index - firstWeekday + 1;
                          bool isCurrentMonth =
                              dayNum > 0 && dayNum <= daysInMonth;
                          bool isSelected = isCurrentMonth &&
                              dayNum == selectedDate.day &&
                              selectedDate.month == displayedMonth.month &&
                              selectedDate.year == displayedMonth.year;

                          return GestureDetector(
                            onTap: isCurrentMonth
                                ? () {
                                    setState(() {
                                      selectedDate = DateTime(
                                        displayedMonth.year,
                                        displayedMonth.month,
                                        dayNum,
                                      );
                                    });
                                  }
                                : null,
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFFF6B9D)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  isCurrentMonth ? '$dayNum' : '',
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.white54,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // Suggested times
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          '🕐',
                          style: TextStyle(fontSize: 20),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Suggested Times',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    _buildTimeSlot('03:00 PM', '04:00 PM'),
                    const SizedBox(height: 10),
                    _buildTimeSlot('06:00 PM', '08:30 PM'),
                    const SizedBox(height: 10),
                    _buildTimeSlot('09:00 AM', '11:00 AM'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSlot(String startTime, String endTime) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2A2550).withOpacity(0.6),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFF3D3A5C),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$startTime - $endTime',
            style: const TextStyle(
              color: Color(0xFFFF6B9D),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: Colors.white30,
            size: 12,
          ),
        ],
      ),
    );
  }
}
