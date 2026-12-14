import 'package:flutter/material.dart';

enum TaskCategory {
  school('School', Icons.school_rounded, Color(0xFF38BDF8)),
  home('Home', Icons.home_rounded, Color(0xFFF472B6)),
  social('Social', Icons.groups_rounded, Color(0xFFA78BFA)),
  transport('Transport', Icons.directions_car_rounded, Color(0xFFFBBF24)),
  health('Health', Icons.favorite_rounded, Color(0xFF34D399));

  const TaskCategory(this.label, this.icon, this.color);
  final String label;
  final IconData icon;
  final Color color;
}

enum CompletionTiming { early, onTime, late, pending }

enum TimePeriod {
  oneWeek('1W', 7),
  twoWeeks('2W', 14),
  oneMonth('1M', 30),
  sixMonths('6M', 180),
  oneYear('1Y', 365),
  all('All', 3650);

  const TimePeriod(this.label, this.days);
  final String label;
  final int days;
}

class FamilyMember {
  const FamilyMember({
    required this.id,
    required this.name,
    required this.role,
    required this.initials,
    required this.accentColor,
    required this.isOnline,
  });

  final String id;
  final String name;
  final String role;
  final String initials;
  final Color accentColor;
  final bool isOnline;
}

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.category,
    required this.scheduledDate,
    required this.timeSlot,
    required this.durationMinutes,
    required this.assigneeId,
    required this.timing,
    this.notes = '',
  });

  final String id;
  final String title;
  final TaskCategory category;
  final DateTime scheduledDate;
  final String timeSlot;
  final int durationMinutes;
  final String assigneeId;
  final CompletionTiming timing;
  final String notes;

  bool get isCompleted => timing != CompletionTiming.pending;

  TaskItem copyWith({
    String? title,
    TaskCategory? category,
    DateTime? scheduledDate,
    String? timeSlot,
    int? durationMinutes,
    String? assigneeId,
    CompletionTiming? timing,
    String? notes,
  }) {
    return TaskItem(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      timeSlot: timeSlot ?? this.timeSlot,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      assigneeId: assigneeId ?? this.assigneeId,
      timing: timing ?? this.timing,
      notes: notes ?? this.notes,
    );
  }
}
