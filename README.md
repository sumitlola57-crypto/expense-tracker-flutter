# 💰 Expense Tracker

A Flutter mobile app to track daily expenses, organize them by category, and view spending insights through interactive charts — built as part of a Tinkering Lab major project.

---

## 📱 Features

- ➕ Add expenses with title, amount, category, and date
- 📋 View all expenses in a scrollable list
- 🔍 Filter expenses by category (Food, Travel, Bills, Shopping)
- 📊 Monthly total spending and category-wise summary
- 🥧 Pie chart visualization of spending by category
- 💾 Local persistence — data survives app restarts (Hive)
- ✅ Form validation on all input fields
- 🗑️ Swipe-to-delete for removing expenses

---

## 🛠️ Tech Stack

| Tool | Purpose |
|---|---|
| Flutter & Dart | Cross-platform app framework |
| Provider | State management |
| Hive | Local on-device database |
| fl_chart | Pie chart visualization |
| intl | Date/number formatting |
| Git & GitHub | Version control |

---

## 📂 Project Structure

```
lib/
├── main.dart                     # App entry point, Hive setup
├── models/
│   ├── expense.dart               # Expense data model (Hive object)
│   └── expense.g.dart             # Auto-generated Hive adapter
├── providers/
│   └── expense_provider.dart      # State management: add/delete/filter/totals
├── screens/
│   ├── home_screen.dart           # Main list, filters, navigation
│   ├── add_expense_screen.dart    # Add expense form
│   └── summary_screen.dart        # Pie chart & category breakdown
└── widgets/                       # Reusable UI components
```

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed
- Android Studio (with an emulator set up) or a physical Android device

### Setup Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/expense_tracker.git
   cd expense_tracker
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapter files** (only needed if `expense.g.dart` is missing)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```
   Select your Android emulator or connected device when prompted.

5. **Build a release APK** (optional)
   ```bash
   flutter build apk --release
   ```
   Output: `build/app/outputs/flutter-apk/app-release.apk`

---

## 📦 APK Download

Since the release APK exceeds convenient GitHub file sizes, it's hosted on Google Drive:

👉 **[Download APK](https://drive.google.com/drive/folders/1WCjO8JQt-NzXSuqJSKH4w3wXi2nJIsav?usp=sharing)**

---



## 🎥 Demo Video

https://drive.google.com/drive/folders/1EqV_s7M9ec5p3PhsK45ugf8YqBw2SYq2?usp=sharing

## ✅ Success Criteria Checklist

- [x] Add at least 10 sample expenses
- [x] Filter expenses by category
- [x] Data persists after app restart
- [x] Chart summarizing category-wise spending

---

## 🧠 What I Learned

- Building layouts with Flutter widgets (`Column`, `Row`, `ListView`, `Container`)
- State management using the Provider pattern
- Handling forms, validation, and date pickers
- Persisting local data with Hive
- Visualizing data with `fl_chart`
- Structuring a clean, scalable Flutter project

---

## 📄 License

This project was built for academic/competition purposes as part of a Tinkering Lab initiative.
