# Task Progress & Family Scheduler

**Live Web Demo:** [https://abhimishra68.github.io/TaskProgressScreen/](https://abhimishra68.github.io/TaskProgressScreen/)

A cross-platform Flutter application for task scheduling, interactive progress analytics, and family task coordination — combining `fl_chart` visualizations, smart calendar scheduling, and a family chat interface.

---

## Screenshots

| Schedule Time | Task Analytics | Category Breakdown | Family Chat | Period Filters |
| :---: | :---: | :---: | :---: | :---: |
| <img width="180" alt="Schedule Time" src="https://github.com/user-attachments/assets/42d961ca-298f-42c8-9102-20f72d69b54b" /> | <img width="180" alt="Task Progress Analytics" src="https://github.com/user-attachments/assets/1d945987-2877-4a94-a595-fc1829f12d56" /> | <img width="180" alt="Category Breakdown" src="https://github.com/user-attachments/assets/dde146b4-5959-4aef-ad95-312a32c55474" /> | <img width="180" alt="Family Chat" src="https://github.com/user-attachments/assets/714902b8-550b-4198-8839-35caae9938a9" /> | <img width="180" alt="Period Filters" src="https://github.com/user-attachments/assets/b5cce67f-65bc-496c-89d0-f145e9a4cc08" /> |

---

## App Architecture & Navigation Flow

```mermaid
flowchart TD
    A[main.dart<br/>MaterialApp & HomeScreen] --> B[IndexedStack / Bottom Navigation]
    B --> C[ScheduleTimeScreen<br/>Calendar + Duration + Smart Slots]
    B --> D[TaskProgressScreen<br/>RepaintBoundary + fl_chart Line & Donut Charts]
    B --> E[FamilyTimeScreen<br/>Family Chat & Task Coordination]
    D --> F[Period Filters<br/>1W / 2W / 1M / 6M / 1Y / All]
```

## Features

- **Task Progress Analytics (`task_progress_screen.dart`):** Interactive line and donut charts built with `fl_chart`, wrapped in `RepaintBoundary` for smooth rendering, with early/on-time/late completion metrics, category distribution, and multi-period filters (`1W`, `2W`, `1M`, `6M`, `1Y`, `All`).
- **Calendar & Smart Scheduling (`schedule_time_screen.dart`):** Interactive monthly calendar picker, duration-based planning, and suggested optimal time slots.
- **Family Collaboration (`family_time_screen.dart`):** Chat-style task coordination interface for assigning and tracking shared family tasks.

## Project Structure

```text
lib/
├── main.dart                         # App entrypoint & HomeScreen bottom navigation
└── screen/
    ├── schedule_time_screen.dart     # Calendar scheduling & optimal time slots
    ├── task_progress_screen.dart     # fl_chart line/donut analytics & period filters
    └── family_time_screen.dart       # Family chat & collaborative task feed
test/
└── widget_test.dart                  # Widget tests covering tab switching & period filters
```

## Tech Stack

- **Framework:** Flutter (Stable) & Dart
- **Charts & Formatting:** `fl_chart`, `intl`, `cupertino_icons`
- **Deployment:** Live Flutter Web demo on GitHub Pages (`gh-pages`), plus full Android/iOS/Desktop support

## Local Setup & Testing

```bash
git clone https://github.com/Abhimishra68/TaskProgressScreen.git
cd TaskProgressScreen
flutter pub get
flutter test
flutter run
```

To build an Android APK:

```bash
flutter build apk --release
```

## Author

**Abhishek Mishra** — [GitHub](https://github.com/Abhimishra68) · [Portfolio](https://abhimishra68.github.io/abhishek-portfolio/)
