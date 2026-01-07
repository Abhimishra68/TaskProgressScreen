

# 📌 Task Progress & Family Scheduler

A beautifully designed Flutter application that helps individuals and families manage tasks, analyze progress, and coordinate schedules efficiently. The app combines analytics, calendar planning, and real-time communication in one seamless experience.

---

## ✨ Features

### 📊 Task Analytics

* Interactive line and donut charts for task progress
* Early, on-time, and late completion tracking
* Task category distribution (School, Social, Transport, etc.)
* Multiple time filters (1W, 2W, 1M, 6M, 1Y, All)
* Color-coded legends with smooth animations

### 📅 Schedule Management

* Elegant calendar-based scheduling
* Month navigation with date picker
* Duration-based task planning
* Suggested optimal time slots

### 👨‍👩‍👧‍👦 Family Collaboration

* Real-time family chat interface
* Task assignment and updates
* Message history with quick actions
* Shared visibility of scheduled tasks

---

## 📱 App Screens

The application consists of **three main screens**:

1. **Schedule Time Screen**
   Calendar-based scheduling with smart time suggestions

2. **Task Progress Screen**
   Analytics dashboard with charts and filters

3. **Family Tasks Screen**
   Chat-based task coordination for family members

---

## 🗂 Project Structure

```
lib/
├── main.dart
├── screens/
│   ├── schedule_time_screen.dart
│   ├── task_progress_screen.dart
│   └── family_tasks_screen.dart
└── models/
    ├── task_model.dart
    └── chat_message_model.dart
```

---

## 📦 Dependencies

| Package  | Version | Purpose                |
| -------- | ------- | ---------------------- |
| fl_chart | ^0.72.0 | Interactive charts     |
| intl     | ^0.19.0 | Date & time formatting |
| flutter  | Stable  | UI framework           |

---

## 🚀 Getting Started

### Prerequisites

* Flutter SDK (latest stable)
* Dart SDK
* Android Studio / Xcode / VS Code

### Installation

```bash
git clone <repository-url>
cd task_progress_app
flutter pub get
flutter run
```

---

## 🎨 Design System

### Color Palette

* Primary Background: `#2D1B69`
* Accent Color: `#FF4081`
* Secondary Color: `#FFD700`
* Surface Color: `#3E2680`
* Text Color: `#FFFFFF`

### UI Styling

* Card Radius: 24px
* Button Radius: 16px
* Input Radius: 12px
* Soft shadows for depth and hierarchy

---

## 🧩 Key Components

* **GradientBackground** – Unified dark gradient theme
* **AnalyticsCard** – Elevated cards for charts
* **DonutChart** – fl_chart pie visualization
* **TimeFilterButton** – Reusable period selector
* **ChatBubble** – Dynamic chat UI
* **BottomNavBar** – 5-icon navigation with active highlight

---

## ⚙️ Customization

### Update Colors

```dart
const Color primaryColor = Color(0xFF2D1B69);
const Color accentColor = Color(0xFFFF4081);
```

### Modify Chart Data

* `lineChartData`
* `tasksDonutData`
* `typesDonutData`

### Add New Time Filters

```dart
enum TimePeriod { oneWeek, twoWeeks, oneMonth, sixMonths, oneYear, all }
```

---

## ⚡ Performance Optimizations

* `RepaintBoundary` for charts
* Optimized data points for smooth animations
* Lazy calendar rendering
* Cached avatars and UI assets

---

## 💻 Platform Support

* ✅ Android (API 21+)
* ✅ iOS (12+)
* ✅ Web
* ✅ Windows / macOS / Linux

---

## ⚠️ Known Limitations

* Max 50 tasks recommended for best performance
* Single-month calendar view
* No persistent storage in current version

---

## 🔮 Future Enhancements

* Push notifications
* Firebase real-time sync
* Local storage (Hive/Sqflite)
* Task recurrence
* Data export (PDF / CSV)
* Theme customization

---

## 📄 License

MIT License © 2026

---

## 🤝 Contributing

Contributions are welcome!
Fork the repository, create a feature branch, and submit a pull request.

---

**Version:** 1.0.0
**Last Updated:** January 2026
**Author:** Flutter UI Team

---
<img width="342" height="693" alt="Screenshot 2026-01-08 001747" src="https://github.com/user-attachments/assets/b5cce67f-65bc-496c-89d0-f145e9a4cc08" />
<img width="342" height="697" alt="Screenshot 2026-01-08 001729" src="https://github.com/user-attachments/assets/714902b8-550b-4198-8839-35caae9938a9" />
<img width="342" height="700" alt="Screenshot 2026-01-08 001721" src="https://github.com/user-attachments/assets/dde146b4-5959-4aef-ad95-312a32c55474" />
<img width="332" height="696" alt="Screenshot 2026-01-08 001654" src="https://github.com/user-attachments/assets/1d945987-2877-4a94-a595-fc1829f12d56" />
<img width="341" height="697" alt="Screenshot 2026-01-08 001642" src="https://github.com/user-attachments/assets/42d961ca-298f-42c8-9102-20f72d69b54b" />

