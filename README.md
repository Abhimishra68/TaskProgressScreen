# Task Progress & Family Scheduler

**Live Interactive Web App:** [https://abhimishra68.github.io/TaskProgressScreen/](https://abhimishra68.github.io/TaskProgressScreen/)

A full-featured, responsive cross-platform **Flutter** application for smart calendar scheduling, interactive `fl_chart` progress analytics, and family task coordination — powered by a shared reactive `ChangeNotifier` state store so every action syncs live across all three screens.

---

## Screenshots

| Smart Calendar & Time Slot Finder | Live Analytics (`fl_chart` + `RepaintBoundary`) | Family Hub & Interactive Task Chat |
| :---: | :---: | :---: |
| ![Schedule Time](docs/screenshots/taskprogress-schedule.png) | ![Task Progress Analytics](docs/screenshots/taskprogress-analytics.png) | ![Family Hub Chat](docs/screenshots/taskprogress-family.png) |

---

## Reactive Architecture & Cross-Screen Flow

```mermaid
flowchart TD
    S[AppState — ChangeNotifier + InheritedNotifier]
    S <-->|Schedule / Toggle / Delete Tasks| A[ScheduleTimeScreen<br/>Calendar + Conflict-Aware Smart Slots + Agenda]
    S <-->|Live Period Filters + Recomputed Charts| B[TaskProgressScreen<br/>KPIs + RepaintBoundary Line & Donut Charts]
    S <-->|Member Filter + Shared Task Cards + Chat| C[FamilyTasksScreen<br/>Live Family Chat + Quick-Assign Dialog]
    A -.->|Auto-posts interactive Task Card| C
    C -.->|Mark Done updates KPIs & Charts| B
```

## Key Features

### 1. Smart Calendar & Time Slot Scheduler (`schedule_time_screen.dart`)
- **Interactive Monthly Calendar:** Navigate months, jump to `Today`, and spot busy dates via green task indicator dots.
- **Conflict-Aware Smart Time Slot Finder:** Pick a duration (`30 Min`, `1 Hour`, `2 Hours`, `3 Hours`) and view dynamically computed open vs. booked slots (`Focus Peak`, `Optimal`, `Afternoon`, `Booked`).
- **Task Creation & Live Agenda:** Schedule new tasks with category, assignee, notes, and optional auto-share to Family Chat; toggle completion or delete tasks directly from the day's agenda.

### 2. Live Progress Analytics (`task_progress_screen.dart`)
- **Dynamic Period Filters:** Switch across `1W`, `2W`, `1M`, `6M`, `1Y`, and `All` to filter real tasks by date range and recompute all metrics & charts live.
- **Live KPI Summary & Streak:** Tracks Completion Rate %, On-Time Delivery %, Active Pending count, and active day streak.
- **2 Interactive `RepaintBoundary`-Optimized Charts:**
  - **Completion Velocity (`CompletionLineChart`):** Dual curved `fl_chart` line chart (Completed vs. Pending) with interactive touch tooltips.
  - **Distribution Donut (`CategoryDonutChart`):** Interactive `fl_chart` donut chart with live `Category` vs. `Timing` (Early / On-Time / Late / Pending) mode toggle and slice-tap highlighting.

### 3. Family Hub & Task Chat (`family_time_screen.dart`)
- **Member Presence & Filtering:** Filter shared tasks and messages by family member (`All Family`, `Abhishek`, `Priya`, `Rohan`, `Mom`) with live pending counts.
- **Pinned Shared Tasks & Embedded Task Cards:** Complete tasks directly from pinned chips or inline chat task cards—immediately updating the Schedule and Progress charts.
- **Live Messaging & Quick Assign:** Send messages, tap quick-reply chips, or open the **Assign Task** dialog to create and post a task straight into the chat feed.

### 4. Responsive Mobile & Desktop Layout
- Automatically adapts between a sleek Material 3 `NavigationBar` on mobile and a `NavigationRail` + centered layout on tablets/desktops (`width >= 820px`), preserving tab state via `IndexedStack`.

---

## Project Structure

```text
lib/
├── main.dart                           # Responsive shell (NavigationRail / NavigationBar) + AppStateScope
├── models/
│   ├── task_item.dart                  # TaskItem, TaskCategory, CompletionTiming, TimePeriod, FamilyMember
│   └── chat_message.dart               # ChatMessage with optional linkedTaskId
├── state/
│   └── app_state.dart                  # Reactive ChangeNotifier store, slot engine & chart aggregations
├── theme/
│   └── app_theme.dart                  # Midnight-indigo glassmorphic color tokens & Material 3 theme
├── widgets/
│   ├── glass_card.dart                 # Reusable frosted card container
│   ├── period_filter_bar.dart          # Animated 1W / 2W / 1M / 6M / 1Y / All selector
│   ├── completion_line_chart.dart      # RepaintBoundary-wrapped fl_chart LineChart
│   └── category_donut_chart.dart       # RepaintBoundary-wrapped fl_chart PieChart (Category / Timing)
└── screen/
    ├── schedule_time_screen.dart       # Calendar, Smart Time Slots, New Task modal & Agenda
    ├── task_progress_screen.dart       # KPIs, Period Filters, Charts & Toggleable Task List
    └── family_time_screen.dart         # Family Filter, Pinned Tasks, Live Chat & Assign Task Dialog
test/
└── widget_test.dart                    # Widget tests covering all 3 screens, RepaintBoundary & live chat
```

## Tech Stack

- **Framework:** Flutter (Stable) & Dart
- **Charts & Formatting:** `fl_chart`, `intl`, `cupertino_icons`
- **State Management:** Native Flutter `ChangeNotifier` + `InheritedNotifier` (`AppStateScope`)
- **Deployment:** Live Flutter Web build on GitHub Pages (`gh-pages`), plus Android/iOS/Desktop support

## Local Setup & Testing

```bash
git clone https://github.com/Abhimishra68/TaskProgressScreen.git
cd TaskProgressScreen
flutter pub get
flutter analyze
flutter test
flutter run
```

## Author

**Abhishek Mishra** — [GitHub](https://github.com/Abhimishra68) · [Portfolio](https://abhimishra68.github.io/abhishek-portfolio/)
