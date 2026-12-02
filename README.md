<!-- README for the TeaBrew iOS app -->
<div align="center">

<img src="TeaBrew/TeaBrew/Assets.xcassets/AppIcon.appiconset/icon.jpg" width="120" alt="TeaBrew app icon"/>

# TeaBrew

**Brew your focus, one cup at a time.**

A time-management app for iOS that combines a Pomodoro timer, a daily calendar and a small reward system built around tea.

<sub>🇧🇷 Tea Brew é um aplicativo de gerenciamento de tempo com cronometragem e organização pelo calendário.</sub>

<a href="https://apps.apple.com/br/app/teabrew/id6749084085"><img src="https://img.shields.io/badge/Download_on_the-App_Store-0D96F6?style=for-the-badge&logo=apple&logoColor=white" alt="Download on the App Store"/></a>

![Swift](https://img.shields.io/badge/Swift-5-F05138?style=flat-square&logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-0D96F6?style=flat-square&logo=swift&logoColor=white)
![Core Data](https://img.shields.io/badge/Core_Data-4B8BBE?style=flat-square&logo=apple&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-18.5+-000000?style=flat-square&logo=apple&logoColor=white)

</div>

<!-- App screenshots (hosted as GitHub user attachments) -->
<p align="center">
  <img src="https://github.com/user-attachments/assets/076b7f23-679e-4aa6-bce8-df9090573402" width="200" alt="TeaBrew screenshot 1"/>
  &nbsp;&nbsp;
  <img src="https://github.com/user-attachments/assets/83226124-595e-4f93-b9e5-dc41ad0dbc18" width="200" alt="TeaBrew screenshot 2"/>
  &nbsp;&nbsp;
  <img src="https://github.com/user-attachments/assets/0d2265cb-ff89-4d41-8151-0afc9ecaf45a" width="200" alt="TeaBrew screenshot 3"/>
</p>

<!-- Quick feature summary -->
<p align="center">
  ⏱️ Pomodoro timer &nbsp;·&nbsp; 📅 Calendar tasks &nbsp;·&nbsp; 📜 Time Line history &nbsp;·&nbsp; 🍃 Coin gamification
</p>

## ✨ Features

### ⏱️ Timer
- Separate **Study Time** and **Rest Time** countdowns.
- Durations adjustable from 5 to 120 minutes in 5-minute steps.
- Pick which tea is "brewing" during your session (each tea has its own illustration).
- **Local notifications** tell you when study or rest time is over, even with the app in the background.
- Finishing a session shows a success screen; cancelling it early shows a failure screen. Both are recorded.

### 📅 Calendar
- Choose a day with a date picker and see it as a 24-hour timeline.
- Create, edit and delete schedule items with a title, description, date and time, duration and color.
- Tap an item to expand it and see its details.

### 🏆 Achievements
- **Leaf coins 🍃**: earn 1 coin for every minute of completed study time.
- **Time Line**: a history of every Pomodoro session, marked as completed or failed. Removing an entry from the history costs 60 coins, so you can't just erase failures for free.
- **Shop**: spend coins to unlock new teas — Black Tea (100 coins) and White Tea (1,000 coins). Green Tea is available from the start.

## 🛠️ Tech Stack

| | |
|---|---|
| **Language** | Swift |
| **UI** | SwiftUI (`TabView`, `NavigationStack`, `Form`, `List` with swipe actions, sheets) |
| **Architecture** | MVVM |
| **Persistence** | Core Data, wrapped in a singleton (`CoreDataModel`) |
| **Notifications** | `UserNotifications` (`UNTimeIntervalNotificationTrigger`) |
| **Reactive timer** | Combine `Timer.publish` |
| **Minimum target** | iOS 18.5, iPhone |

## 🏗️ Architecture

```
View  ──►  CoredataViewModel (ObservableObject, @Published state)  ──►  CoreDataModel (Core Data stack + CRUD)
```

- **Views** only read published state and call view model methods.
- **`CoredataViewModel`** exposes schedules, Pomodoro sessions, coins and unlocked teas to the UI.
- **`CoreDataModel`** owns the `NSPersistentContainer` and contains every create / fetch / update / delete operation.

### Core Data entities

| Entity | Attributes | Purpose |
|---|---|---|
| `Schedule` | `title`, `desc`, `date`, `duration`, `color` | Calendar items |
| `Pomodoro` | `time`, `timeDate`, `isDone` | Session history for the Time Line |
| `Coins` | `coins` | Leaf coin balance |
| `Tea` | `greenTea`, `blackTea`, `whiteTea` | Which teas are unlocked |

## 📁 Project Structure

```
TeaBrew/
├── TeaBrewApp.swift          # App entry point
├── Model/
│   ├── CoreDataModel.swift   # Core Data stack and CRUD operations
│   ├── Model.xcdatamodeld    # Core Data schema
│   ├── DateExtension.swift   # Date/time formatting helpers and notification cleanup
│   ├── MyColores.swift       # Color options for schedule items
│   └── NavigationTitleColor.swift
├── ViewModel/
│   └── CoredataViewModel.swift
├── Views/
│   ├── ContentView.swift     # Tab bar (Timer · Calendar · Achievement)
│   ├── Timer/                # Study and rest timers, edit sheet, success/failure screens
│   ├── Calendar/             # Daily timeline, create/edit schedule
│   └── Achievement/          # Time Line history and tea shop
└── Assets.xcassets           # Colors, tea illustrations, app icon
```

## 🚀 Getting Started

1. Clone the repository
   ```bash
   git clone https://github.com/Anshushu000/TeaBrew.git
   ```
2. Open `TeaBrew.xcodeproj` in Xcode 16 or later.
3. Select an iPhone simulator or device running iOS 18.5+ and press **Run** (⌘R).

No external dependencies or API keys are needed.

## 👤 Author

**Anshu Li** — iOS Developer · Apple Developer Academy

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/anshu-li/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/Anshushu000)
