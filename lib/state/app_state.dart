import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../models/task_item.dart';
import '../theme/app_theme.dart';

class TimeSlotSuggestion {
  const TimeSlotSuggestion({
    required this.label,
    required this.isAvailable,
    required this.tag,
  });

  final String label;
  final bool isAvailable;
  final String tag;
}

class ChartBucket {
  const ChartBucket({
    required this.label,
    required this.completed,
    required this.pending,
  });

  final String label;
  final int completed;
  final int pending;
}

class AppState extends ChangeNotifier {
  AppState() {
    _seedInitialData();
  }

  static const String currentUserId = 'abhishek';

  final List<FamilyMember> members = const [
    FamilyMember(
      id: 'abhishek',
      name: 'Abhishek',
      role: 'Organizer',
      initials: 'AM',
      accentColor: AppColors.accentCyan,
      isOnline: true,
    ),
    FamilyMember(
      id: 'priya',
      name: 'Priya',
      role: 'Sister',
      initials: 'PS',
      accentColor: AppColors.accentPink,
      isOnline: true,
    ),
    FamilyMember(
      id: 'rohan',
      name: 'Rohan',
      role: 'Brother',
      initials: 'RM',
      accentColor: AppColors.accentAmber,
      isOnline: false,
    ),
    FamilyMember(
      id: 'mom',
      name: 'Mom',
      role: 'Parent',
      initials: 'MM',
      accentColor: AppColors.accentEmerald,
      isOnline: true,
    ),
  ];

  final List<TaskItem> _tasks = [];
  final List<ChatMessage> _messages = [];
  TimePeriod _selectedPeriod = TimePeriod.oneMonth;
  String? _selectedMemberFilterId; // null = All family members

  List<TaskItem> get tasks => List.unmodifiable(_tasks);
  List<ChatMessage> get messages => List.unmodifiable(_messages);
  TimePeriod get selectedPeriod => _selectedPeriod;
  String? get selectedMemberFilterId => _selectedMemberFilterId;

  FamilyMember memberById(String id) {
    return members.firstWhere(
      (m) => m.id == id,
      orElse: () => members.first,
    );
  }

  TaskItem? taskById(String id) {
    for (final t in _tasks) {
      if (t.id == id) return t;
    }
    return null;
  }

  void setPeriod(TimePeriod period) {
    if (_selectedPeriod == period) return;
    _selectedPeriod = period;
    notifyListeners();
  }

  void setMemberFilter(String? memberId) {
    if (_selectedMemberFilterId == memberId) return;
    _selectedMemberFilterId = memberId;
    notifyListeners();
  }

  List<TaskItem> tasksForDate(DateTime date) {
    return _tasks.where((t) => _isSameDay(t.scheduledDate, date)).toList()
      ..sort((a, b) => a.timeSlot.compareTo(b.timeSlot));
  }

  bool hasTasksOnDate(DateTime date) {
    return _tasks.any((t) => _isSameDay(t.scheduledDate, date));
  }

  List<TaskItem> get tasksInSelectedPeriod {
    final now = DateTime.now();
    final cutoff = now.subtract(Duration(days: _selectedPeriod.days));
    return _tasks
        .where((t) => !t.scheduledDate.isBefore(cutoff))
        .toList()
      ..sort((a, b) => b.scheduledDate.compareTo(a.scheduledDate));
  }

  double get completionRate {
    final list = tasksInSelectedPeriod;
    if (list.isEmpty) return 0;
    final done = list.where((t) => t.isCompleted).length;
    return (done / list.length) * 100;
  }

  double get onTimeRate {
    final completed =
        tasksInSelectedPeriod.where((t) => t.isCompleted).toList();
    if (completed.isEmpty) return 0;
    final good = completed
        .where((t) =>
            t.timing == CompletionTiming.early ||
            t.timing == CompletionTiming.onTime)
        .length;
    return (good / completed.length) * 100;
  }

  int get completedCount =>
      tasksInSelectedPeriod.where((t) => t.isCompleted).length;

  int get pendingCount =>
      tasksInSelectedPeriod.where((t) => !t.isCompleted).length;

  int get activeStreakDays {
    final now = DateTime.now();
    int streak = 0;
    for (int i = 0; i < 30; i++) {
      final day = DateTime(now.year, now.month, now.day - i);
      final dayTasks = tasksForDate(day);
      if (dayTasks.any((t) => t.isCompleted)) {
        streak++;
      } else if (i > 0) {
        break;
      }
    }
    return streak < 1 ? 1 : streak;
  }

  Map<CompletionTiming, int> get timingBreakdown {
    final map = <CompletionTiming, int>{
      CompletionTiming.early: 0,
      CompletionTiming.onTime: 0,
      CompletionTiming.late: 0,
      CompletionTiming.pending: 0,
    };
    for (final t in tasksInSelectedPeriod) {
      map[t.timing] = (map[t.timing] ?? 0) + 1;
    }
    return map;
  }

  Map<TaskCategory, int> get categoryBreakdown {
    final map = <TaskCategory, int>{};
    for (final c in TaskCategory.values) {
      map[c] = 0;
    }
    for (final t in tasksInSelectedPeriod) {
      map[t.category] = (map[t.category] ?? 0) + 1;
    }
    return map;
  }

  List<ChartBucket> get trendBuckets {
    final list = tasksInSelectedPeriod;
    final now = DateTime.now();
    const bucketCount = 6;
    final totalDays = _selectedPeriod == TimePeriod.all
        ? 360
        : _selectedPeriod.days.clamp(6, 365);
    final span = (totalDays / bucketCount).ceil();

    final buckets = <ChartBucket>[];
    for (int i = bucketCount - 1; i >= 0; i--) {
      final end = now.subtract(Duration(days: i * span));
      final start = end.subtract(Duration(days: span));
      int done = 0;
      int pending = 0;
      for (final t in list) {
        if (!t.scheduledDate.isBefore(start) &&
            !t.scheduledDate.isAfter(end.add(const Duration(days: 1)))) {
          if (t.isCompleted) {
            done++;
          } else {
            pending++;
          }
        }
      }
      final label = _selectedPeriod == TimePeriod.oneWeek
          ? _weekdayShort(end.weekday)
          : '${end.day}/${end.month}';
      buckets.add(ChartBucket(label: label, completed: done, pending: pending));
    }
    return buckets;
  }

  List<TimeSlotSuggestion> suggestedSlotsFor(
    DateTime date,
    int durationMinutes,
  ) {
    final taken = tasksForDate(date).map((t) => t.timeSlot).toSet();
    final baseSlots = <(String, String)>[
      ('08:30 AM', 'Focus Peak'),
      ('10:30 AM', 'Optimal'),
      ('02:00 PM', 'Afternoon'),
      ('04:30 PM', 'Family Slot'),
      ('07:00 PM', 'Evening'),
    ];
    return baseSlots.map((entry) {
      final isFree = !taken.contains(entry.$1);
      final tag = !isFree
          ? 'Booked'
          : durationMinutes >= 120
              ? 'Deep Block'
              : entry.$2;
      return TimeSlotSuggestion(
        label: entry.$1,
        isAvailable: isFree,
        tag: tag,
      );
    }).toList();
  }

  TaskItem addTask({
    required String title,
    required TaskCategory category,
    required DateTime scheduledDate,
    required String timeSlot,
    required int durationMinutes,
    required String assigneeId,
    String notes = '',
    bool shareToFamilyChat = true,
  }) {
    final id = 'task_${DateTime.now().microsecondsSinceEpoch}';
    final task = TaskItem(
      id: id,
      title: title.trim(),
      category: category,
      scheduledDate: DateTime(
        scheduledDate.year,
        scheduledDate.month,
        scheduledDate.day,
      ),
      timeSlot: timeSlot,
      durationMinutes: durationMinutes,
      assigneeId: assigneeId,
      timing: CompletionTiming.pending,
      notes: notes.trim(),
    );
    _tasks.insert(0, task);

    if (shareToFamilyChat) {
      final assignee = memberById(assigneeId);
      _messages.add(
        ChatMessage(
          id: 'msg_${DateTime.now().microsecondsSinceEpoch}',
          senderId: currentUserId,
          text: 'Scheduled "${task.title}" for ${assignee.name} at $timeSlot',
          timestamp: DateTime.now(),
          linkedTaskId: task.id,
        ),
      );
    }
    notifyListeners();
    return task;
  }

  void toggleTaskCompletion(String taskId) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;
    final current = _tasks[index];
    final nextTiming = current.isCompleted
        ? CompletionTiming.pending
        : CompletionTiming.onTime;
    _tasks[index] = current.copyWith(timing: nextTiming);
    notifyListeners();
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((t) => t.id == taskId);
    notifyListeners();
  }

  void sendChatMessage(String text, {String? linkedTaskId}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _messages.add(
      ChatMessage(
        id: 'msg_${DateTime.now().microsecondsSinceEpoch}',
        senderId: currentUserId,
        text: trimmed,
        timestamp: DateTime.now(),
        linkedTaskId: linkedTaskId,
      ),
    );
    notifyListeners();
  }

  int pendingTasksCountForMember(String memberId) {
    return _tasks
        .where((t) => t.assigneeId == memberId && !t.isCompleted)
        .length;
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _weekdayShort(int weekday) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[(weekday - 1).clamp(0, 6)];
  }

  void _seedInitialData() {
    final now = DateTime.now();
    DateTime daysAgo(int d) => DateTime(now.year, now.month, now.day - d);

    _tasks.addAll([
      TaskItem(
        id: 't1',
        title: 'Algorithm Practice & Mock Review',
        category: TaskCategory.school,
        scheduledDate: daysAgo(0),
        timeSlot: '10:30 AM',
        durationMinutes: 90,
        assigneeId: 'abhishek',
        timing: CompletionTiming.early,
        notes: 'Revise graphs, DP, and Flutter state architecture',
      ),
      TaskItem(
        id: 't2',
        title: 'Evening Grocery & Pantry Restock',
        category: TaskCategory.home,
        scheduledDate: daysAgo(0),
        timeSlot: '04:30 PM',
        durationMinutes: 60,
        assigneeId: 'mom',
        timing: CompletionTiming.pending,
        notes: 'Fresh produce, milk, oats, coffee beans',
      ),
      TaskItem(
        id: 't3',
        title: 'Family Dinner & Weekly Sync',
        category: TaskCategory.social,
        scheduledDate: daysAgo(0),
        timeSlot: '07:00 PM',
        durationMinutes: 60,
        assigneeId: 'priya',
        timing: CompletionTiming.pending,
      ),
      TaskItem(
        id: 't4',
        title: 'Morning 5K Run & Mobility',
        category: TaskCategory.health,
        scheduledDate: daysAgo(1),
        timeSlot: '08:30 AM',
        durationMinutes: 45,
        assigneeId: 'abhishek',
        timing: CompletionTiming.early,
      ),
      TaskItem(
        id: 't5',
        title: 'Airport Drop-off Coordination',
        category: TaskCategory.transport,
        scheduledDate: daysAgo(1),
        timeSlot: '02:00 PM',
        durationMinutes: 90,
        assigneeId: 'rohan',
        timing: CompletionTiming.onTime,
      ),
      TaskItem(
        id: 't6',
        title: 'Science Project Presentation Prep',
        category: TaskCategory.school,
        scheduledDate: daysAgo(2),
        timeSlot: '04:30 PM',
        durationMinutes: 120,
        assigneeId: 'priya',
        timing: CompletionTiming.onTime,
      ),
      TaskItem(
        id: 't7',
        title: 'Kitchen Deep Clean & Organizing',
        category: TaskCategory.home,
        scheduledDate: daysAgo(3),
        timeSlot: '10:30 AM',
        durationMinutes: 90,
        assigneeId: 'mom',
        timing: CompletionTiming.late,
      ),
      TaskItem(
        id: 't8',
        title: 'Car Service & Tire Pressure Check',
        category: TaskCategory.transport,
        scheduledDate: daysAgo(5),
        timeSlot: '02:00 PM',
        durationMinutes: 60,
        assigneeId: 'rohan',
        timing: CompletionTiming.onTime,
      ),
      TaskItem(
        id: 't9',
        title: 'Weekend Family Board Games',
        category: TaskCategory.social,
        scheduledDate: daysAgo(6),
        timeSlot: '07:00 PM',
        durationMinutes: 120,
        assigneeId: 'priya',
        timing: CompletionTiming.early,
      ),
      TaskItem(
        id: 't10',
        title: 'Quarterly Dental Checkup',
        category: TaskCategory.health,
        scheduledDate: daysAgo(10),
        timeSlot: '10:30 AM',
        durationMinutes: 60,
        assigneeId: 'mom',
        timing: CompletionTiming.onTime,
      ),
      TaskItem(
        id: 't11',
        title: 'Utility Bills & Budget Review',
        category: TaskCategory.home,
        scheduledDate: daysAgo(12),
        timeSlot: '04:30 PM',
        durationMinutes: 45,
        assigneeId: 'abhishek',
        timing: CompletionTiming.early,
      ),
      TaskItem(
        id: 't12',
        title: 'System Design Study Group',
        category: TaskCategory.school,
        scheduledDate: daysAgo(18),
        timeSlot: '07:00 PM',
        durationMinutes: 90,
        assigneeId: 'abhishek',
        timing: CompletionTiming.onTime,
      ),
      TaskItem(
        id: 't13',
        title: 'Grandparents Weekend Visit',
        category: TaskCategory.social,
        scheduledDate: daysAgo(24),
        timeSlot: '02:00 PM',
        durationMinutes: 180,
        assigneeId: 'rohan',
        timing: CompletionTiming.early,
      ),
      TaskItem(
        id: 't14',
        title: 'Semester Capstone Demo',
        category: TaskCategory.school,
        scheduledDate: daysAgo(45),
        timeSlot: '10:30 AM',
        durationMinutes: 120,
        assigneeId: 'abhishek',
        timing: CompletionTiming.early,
      ),
      TaskItem(
        id: 't15',
        title: 'Annual Health Screening',
        category: TaskCategory.health,
        scheduledDate: daysAgo(90),
        timeSlot: '08:30 AM',
        durationMinutes: 90,
        assigneeId: 'mom',
        timing: CompletionTiming.onTime,
      ),
      TaskItem(
        id: 't16',
        title: 'Home Wi-Fi Mesh Upgrade',
        category: TaskCategory.home,
        scheduledDate: daysAgo(140),
        timeSlot: '04:30 PM',
        durationMinutes: 60,
        assigneeId: 'rohan',
        timing: CompletionTiming.late,
      ),
      TaskItem(
        id: 't17',
        title: 'Family Road Trip Planning',
        category: TaskCategory.transport,
        scheduledDate: daysAgo(220),
        timeSlot: '07:00 PM',
        durationMinutes: 60,
        assigneeId: 'priya',
        timing: CompletionTiming.onTime,
      ),
    ]);

    _messages.addAll([
      ChatMessage(
        id: 'm1',
        senderId: 'mom',
        text: 'Morning everyone! I added today’s grocery restock so we’re ready for dinner.',
        timestamp: now.subtract(const Duration(hours: 3)),
        linkedTaskId: 't2',
      ),
      ChatMessage(
        id: 'm2',
        senderId: 'priya',
        text: 'Got the Family Dinner & Weekly Sync on the calendar for 7:00 PM.',
        timestamp: now.subtract(const Duration(hours: 2, minutes: 10)),
        linkedTaskId: 't3',
      ),
      ChatMessage(
        id: 'm3',
        senderId: 'abhishek',
        text: 'Finished my morning algorithm review early! I can help with groceries at 4:30 PM.',
        timestamp: now.subtract(const Duration(minutes: 45)),
        linkedTaskId: 't1',
      ),
      ChatMessage(
        id: 'm4',
        senderId: 'rohan',
        text: 'Awesome — ping me here if anyone needs a ride after 6 PM.',
        timestamp: now.subtract(const Duration(minutes: 18)),
      ),
    ]);
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in widget tree');
    return scope!.notifier!;
  }
}
