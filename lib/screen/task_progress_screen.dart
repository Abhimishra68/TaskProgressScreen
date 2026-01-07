import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class TaskProgressScreen extends StatefulWidget {
  const TaskProgressScreen({Key? key}) : super(key: key);

  @override
  State<TaskProgressScreen> createState() => _TaskProgressScreenState();
}

class _TaskProgressScreenState extends State<TaskProgressScreen> {
  int selectedTimeFilter = 0; // 0 = 1W, 1 = 2W, 2 = 1M, 3 = 6M, 4 = 1Y, 5 = All
  int selectedNavIndex = 3;

  final List<String> timeFilters = ['1W', '2W', '1M', '6M', '1Y', 'All'];

  // Line chart data
  List<FlSpot> getIncompleteData() {
    return [
      const FlSpot(0, 1),
      const FlSpot(1, 2),
      const FlSpot(2, 3),
      const FlSpot(3, 5),
      const FlSpot(4, 7),
      const FlSpot(5, 6),
      const FlSpot(6, 8),
    ];
  }

  List<FlSpot> getCompletedData() {
    return [
      const FlSpot(0, 2),
      const FlSpot(1, 3),
      const FlSpot(2, 5),
      const FlSpot(3, 7),
      const FlSpot(4, 9),
      const FlSpot(5, 11),
      const FlSpot(6, 12),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF1A237E),
              const Color(0xFF283593),
              const Color(0xFF1A237E),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Title
                  const Padding(
                    padding: EdgeInsets.only(bottom: 24.0),
                    child: Text(
                      'Task Progress',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // Analytics Card
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C3E50),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Legend
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 12,
                                    height: 12,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFC107),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Incomplete',
                                    style: TextStyle(
                                      color: Color(0xFFFFC107),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 32),
                              Row(
                                children: [
                                  Container(
                                    width: 12,
                                    height: 12,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE91E63),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Completed',
                                    style: TextStyle(
                                      color: Color(0xFFE91E63),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Line Chart
                          SizedBox(
                            height: 250,
                            child: LineChart(
                              LineChartData(
                                gridData: FlGridData(
                                  show: true,
                                  drawVerticalLine: false,
                                  horizontalInterval: 2,
                                  getDrawingHorizontalLine: (value) {
                                    return FlLine(
                                      color: Colors.white.withOpacity(0.1),
                                      strokeWidth: 1,
                                    );
                                  },
                                ),
                                titlesData: FlTitlesData(
                                  topTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                  rightTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      getTitlesWidget: (value, meta) {
                                        const titles = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                                        if (value.toInt() >= 0 && value.toInt() < titles.length) {
                                          return Text(
                                            titles[value.toInt()],
                                            style: const TextStyle(
                                              color: Colors.white54,
                                              fontSize: 12,
                                            ),
                                          );
                                        }
                                        return const Text('');
                                      },
                                    ),
                                  ),
                                  leftTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      getTitlesWidget: (value, meta) {
                                        return Text(
                                          '${value.toInt()}',
                                          style: const TextStyle(
                                            color: Colors.white54,
                                            fontSize: 10,
                                          ),
                                        );
                                      },
                                      interval: 2,
                                      reservedSize: 30,
                                    ),
                                  ),
                                ),
                                borderData: FlBorderData(show: false),
                                lineBarsData: [
                                  // Incomplete line (Yellow)
                                  LineChartBarData(
                                    spots: getIncompleteData(),
                                    isCurved: true,
                                    color: const Color(0xFFFFC107),
                                    barWidth: 3,
                                    isStrokeCapRound: true,
                                    dotData: FlDotData(
                                      show: true,
                                      getDotPainter: (spot, percent, barData, index) {
                                        return FlDotCirclePainter(
                                          radius: 4,
                                          color: const Color(0xFFFFC107),
                                          strokeWidth: 2,
                                          strokeColor: Colors.white,
                                        );
                                      },
                                    ),
                                  ),
                                  // Completed line (Pink)
                                  LineChartBarData(
                                    spots: getCompletedData(),
                                    isCurved: true,
                                    color: const Color(0xFFE91E63),
                                    barWidth: 3,
                                    isStrokeCapRound: true,
                                    dotData: FlDotData(
                                      show: true,
                                      getDotPainter: (spot, percent, barData, index) {
                                        return FlDotCirclePainter(
                                          radius: 4,
                                          color: const Color(0xFFE91E63),
                                          strokeWidth: 2,
                                          strokeColor: Colors.white,
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Time Filter Buttons
                          SizedBox(
                            height: 40,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: timeFilters.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 12.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedTimeFilter = index;
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: selectedTimeFilter == index
                                            ? const Color(0xFFE91E63)
                                            : Colors.white.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(20),
                                        border: selectedTimeFilter == index
                                            ? null
                                            : Border.all(
                                                color: Colors.white.withOpacity(0.3),
                                                width: 1,
                                              ),
                                      ),
                                      child: Text(
                                        timeFilters[index],
                                        style: TextStyle(
                                          color: selectedTimeFilter == index
                                              ? Colors.white
                                              : Colors.white70,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 28),

                          // Tasks Donut Chart
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Tasks',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 150,
                                      child: PieChart(
                                        PieChartData(
                                          sections: [
                                            PieChartSectionData(
                                              value: 30,
                                              color: const Color(0xFFFFC107),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                            PieChartSectionData(
                                              value: 35,
                                              color: const Color(0xFF42A5F5),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                            PieChartSectionData(
                                              value: 20,
                                              color: const Color(0xFFE91E63),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                            PieChartSectionData(
                                              value: 15,
                                              color: const Color(0xFF6C63FF),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                          ],
                                          centerSpaceRadius: 40,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    _buildLegendItem(
                                      '30%',
                                      'Completed early',
                                      const Color(0xFFFFC107),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      '35%',
                                      'Completed on time',
                                      const Color(0xFF42A5F5),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      '20%',
                                      'Completed late',
                                      const Color(0xFFE91E63),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      '15%',
                                      'Overdue',
                                      const Color(0xFF6C63FF),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 24),
                              // Types Donut Chart
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Types',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 150,
                                      child: PieChart(
                                        PieChartData(
                                          sections: [
                                            PieChartSectionData(
                                              value: 30,
                                              color: const Color(0xFFFFC107),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                            PieChartSectionData(
                                              value: 25,
                                              color: const Color(0xFFE91E63),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                            PieChartSectionData(
                                              value: 20,
                                              color: const Color(0xFF42A5F5),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                            PieChartSectionData(
                                              value: 15,
                                              color: const Color(0xFF6C63FF),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                            PieChartSectionData(
                                              value: 10,
                                              color: const Color(0xFF26A69A),
                                              radius: 50,
                                              showTitle: false,
                                            ),
                                          ],
                                          centerSpaceRadius: 40,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    _buildLegendItem(
                                      '30%',
                                      'School',
                                      const Color(0xFFFFC107),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      '25%',
                                      'Extra Curricular',
                                      const Color(0xFFE91E63),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      '20%',
                                      'Social',
                                      const Color(0xFF42A5F5),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      '15%',
                                      'Transportation',
                                      const Color(0xFF6C63FF),
                                    ),
                                    const SizedBox(height: 8),
                                    _buildLegendItem(
                                      '10%',
                                      'Others',
                                      const Color(0xFF26A69A),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
      // Bottom Navigation Bar
      // bottomNavigationBar: Container(
      //   decoration: BoxDecoration(
      //     color: const Color(0xFF2C3E50),
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.black.withOpacity(0.3),
      //         blurRadius: 15,
      //         offset: const Offset(0, -5),
      //       ),
      //     ],
      //   ),
      //   child: BottomNavigationBar(
      //     currentIndex: selectedNavIndex,
      //     onTap: (index) {
      //       setState(() {
      //         selectedNavIndex = index;
      //       });
      //     },
      //     type: BottomNavigationBarType.fixed,
      //     backgroundColor: Colors.transparent,
      //     elevation: 0,
      //     selectedItemColor: const Color(0xFFE91E63),
      //     unselectedItemColor: Colors.white54,
      //     items: const [
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.home),
      //         label: '',
      //       ),
      //     //  BottomNavigationBarItem(
      //         // icon: Icon(Icons.calendar_today),
      //         // label: '',
      //   //    ),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.people),
      //         label: '',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.analytics),
      //         label: '',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.person),
      //         label: '',
      //       ),
      //     ],
      //   ),
     // ),
    );
  }

  Widget _buildLegendItem(String percentage, String label, Color color) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                percentage,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
