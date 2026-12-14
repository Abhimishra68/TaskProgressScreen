import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/chat_message.dart';
import '../models/task_item.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class FamilyTasksScreen extends StatefulWidget {
  const FamilyTasksScreen({super.key});

  @override
  State<FamilyTasksScreen> createState() => _FamilyTasksScreenState();
}

class _FamilyTasksScreenState extends State<FamilyTasksScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  static const _quickReplies = [
    'On it! 👍',
    'Just finished ✅',
    'Can someone help?',
    'Running 10 mins late',
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(AppState state, [String? preset]) {
    final text = (preset ?? _messageController.text).trim();
    if (text.isEmpty) return;
    state.sendChatMessage(text);
    if (preset == null) _messageController.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _openQuickAssignDialog(BuildContext context, AppState state) async {
    final titleCtrl = TextEditingController();
    String assigneeId = state.selectedMemberFilterId ?? 'priya';
    TaskCategory category = TaskCategory.home;

    await showDialog<void>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: AppColors.border),
              ),
              title: const Text(
                'Assign Family Task',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: titleCtrl,
                    autofocus: true,
                    style: const TextStyle(color: AppColors.textPrimary),
                    decoration: const InputDecoration(
                      labelText: 'Task Title',
                      hintText: 'e.g. Pick up pharmacy order',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Assign To',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: state.members.map((m) {
                      final active = m.id == assigneeId;
                      return ChoiceChip(
                        selected: active,
                        onSelected: (_) =>
                            setDialogState(() => assigneeId = m.id),
                        label: Text(m.name),
                        selectedColor: m.accentColor.withValues(alpha: 0.25),
                        backgroundColor: AppColors.bgDeep,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Category',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: TaskCategory.values.map((c) {
                      final active = c == category;
                      return ChoiceChip(
                        selected: active,
                        onSelected: (_) => setDialogState(() => category = c),
                        label: Text(c.label),
                        selectedColor: c.color.withValues(alpha: 0.22),
                        backgroundColor: AppColors.bgDeep,
                      );
                    }).toList(),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  onPressed: () {
                    if (titleCtrl.text.trim().isEmpty) return;
                    state.addTask(
                      title: titleCtrl.text,
                      category: category,
                      scheduledDate: DateTime.now(),
                      timeSlot: '04:30 PM',
                      durationMinutes: 45,
                      assigneeId: assigneeId,
                      shareToFamilyChat: true,
                    );
                    Navigator.pop(ctx);
                  },
                  child: const Text('Assign & Post'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final filterId = state.selectedMemberFilterId;

    final filteredMessages = filterId == null
        ? state.messages
        : state.messages.where((m) {
            if (m.senderId == filterId) return true;
            if (m.linkedTaskId != null) {
              final t = state.taskById(m.linkedTaskId!);
              if (t != null && t.assigneeId == filterId) return true;
            }
            return false;
          }).toList();

    final pinnedTasks = state.tasks
        .where((t) => filterId == null || t.assigneeId == filterId)
        .take(6)
        .toList();

    final onlineCount = state.members.where((m) => m.isOnline).length;

    return Container(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Family Hub',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.accentEmerald,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                '$onlineCount of ${state.members.length} family members online',
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: () => _openQuickAssignDialog(context, state),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.accentPink,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.assignment_add, size: 18),
                    label: const Text('Assign Task'),
                  ),
                ],
              ),
            ),

            // Family Member Filter Strip
            SizedBox(
              height: 46,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      selected: filterId == null,
                      onSelected: (_) => state.setMemberFilter(null),
                      label: const Text('All Family'),
                      selectedColor: AppColors.primary,
                      backgroundColor: AppColors.surface,
                      labelStyle: TextStyle(
                        color: filterId == null
                            ? Colors.white
                            : AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  ...state.members.map((m) {
                    final active = filterId == m.id;
                    final pending = state.pendingTasksCountForMember(m.id);
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        selected: active,
                        onSelected: (_) =>
                            state.setMemberFilter(active ? null : m.id),
                        avatar: CircleAvatar(
                          backgroundColor: m.accentColor.withValues(alpha: 0.25),
                          child: Text(
                            m.initials,
                            style: TextStyle(
                              color: m.accentColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        label: Text(
                          pending > 0 ? '${m.name} ($pending)' : m.name,
                        ),
                        selectedColor: m.accentColor.withValues(alpha: 0.25),
                        backgroundColor: AppColors.surface,
                        labelStyle: TextStyle(
                          color: active ? Colors.white : AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),

            // Pinned Shared Tasks Strip
            if (pinnedTasks.isNotEmpty)
              SizedBox(
                height: 62,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                  itemCount: pinnedTasks.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final task = pinnedTasks[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => state.toggleTaskCompletion(task.id),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: task.isCompleted
                                ? AppColors.accentEmerald.withValues(alpha: 0.5)
                                : AppColors.border,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              task.isCompleted
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              size: 16,
                              color: task.isCompleted
                                  ? AppColors.accentEmerald
                                  : task.category.color,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              task.title,
                              style: TextStyle(
                                color: task.isCompleted
                                    ? AppColors.textMuted
                                    : AppColors.textPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                decoration: task.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

            const Divider(color: AppColors.border, height: 12, thickness: 0.6),

            // Live Chat & Shared Task Cards Feed
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                itemCount: filteredMessages.length,
                itemBuilder: (context, idx) {
                  final msg = filteredMessages[idx];
                  return _ChatBubble(
                    message: msg,
                    state: state,
                  );
                },
              ),
            ),

            // Quick Replies
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _quickReplies.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, idx) {
                  final text = _quickReplies[idx];
                  return ActionChip(
                    onPressed: () => _sendMessage(state, text),
                    backgroundColor: AppColors.surface,
                    side: const BorderSide(color: AppColors.border),
                    label: Text(
                      text,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Composer Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(color: AppColors.textPrimary),
                      onSubmitted: (_) => _sendMessage(state),
                      decoration: const InputDecoration(
                        hintText: 'Message your family or coordinate a task...',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: IconButton(
                      tooltip: 'Send message',
                      onPressed: () => _sendMessage(state),
                      icon: const Icon(Icons.send_rounded, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message, required this.state});

  final ChatMessage message;
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final sender = state.memberById(message.senderId);
    final isMe = message.senderId == AppState.currentUserId;
    final linkedTask = message.linkedTaskId != null
        ? state.taskById(message.linkedTaskId!)
        : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe) ...[
            CircleAvatar(
              radius: 18,
              backgroundColor: sender.accentColor.withValues(alpha: 0.22),
              child: Text(
                sender.initials,
                style: TextStyle(
                  color: sender.accentColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 10),
          ],
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment:
                    isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '${sender.name} · ${DateFormat('hh:mm a').format(message.timestamp)}',
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: isMe ? AppColors.primaryGradient : null,
                      color: isMe ? null : AppColors.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomLeft: Radius.circular(isMe ? 18 : 4),
                        bottomRight: Radius.circular(isMe ? 4 : 18),
                      ),
                      border: isMe
                          ? null
                          : Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          message.text,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            height: 1.35,
                          ),
                        ),
                        if (linkedTask != null) ...[
                          const SizedBox(height: 10),
                          GlassCard(
                            padding: const EdgeInsets.all(12),
                            borderRadius: 14,
                            child: Row(
                              children: [
                                Icon(
                                  linkedTask.category.icon,
                                  color: linkedTask.category.color,
                                  size: 20,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        linkedTask.title,
                                        style: const TextStyle(
                                          color: AppColors.textPrimary,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '${DateFormat('MMM d').format(linkedTask.scheduledDate)} · ${linkedTask.timeSlot}',
                                        style: const TextStyle(
                                          color: AppColors.textMuted,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      state.toggleTaskCompletion(linkedTask.id),
                                  style: TextButton.styleFrom(
                                    foregroundColor: linkedTask.isCompleted
                                        ? AppColors.accentEmerald
                                        : AppColors.accentCyan,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                  ),
                                  child: Text(
                                    linkedTask.isCompleted
                                        ? 'Done ✓'
                                        : 'Mark Done',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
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
}
