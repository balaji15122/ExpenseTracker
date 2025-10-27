# Expense Tracker App

A beautiful and responsive Flutter expense tracking application with local storage using Hive.

## Features

✅ **Add Expenses** - Create new expense entries with title, amount, and date
✅ **Delete Expenses** - Remove expense entries with confirmation dialog
✅ **View All Expenses** - Display all expenses in a clean, scrollable list
✅ **Total Summary** - See your total expenses at a glance with a prominent card
✅ **Local Storage** - All data persists locally using Hive database
✅ **State Management** - Efficient state management using Provider pattern
✅ **Form Validation** - Input validation for all expense fields
✅ **Date Picker** - Easy date selection with Material Design date picker
✅ **Clean UI** - Modern, responsive design with Material Design 3

## Tech Stack

- **Flutter** - UI framework
- **Hive** - Fast and lightweight local database
- **Provider** - State management solution
- **intl** - Date formatting

## Project Structure

```
lib/
├── main.dart                    # App entry point, Hive initialization
├── models/
│   ├── expense.dart            # Expense model with Hive annotations
│   └── expense.g.dart          # Generated Hive adapter
├── providers/
│   └── expense_provider.dart   # ExpenseProvider with ChangeNotifier
└── screens/
    ├── home_screen.dart        # Main screen with expense list
    └── add_expense_screen.dart # Form to add new expenses
```

## Getting Started

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd expense_tracker
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate Hive adapters:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app:
```bash
flutter run
```

## Usage

### Adding an Expense
1. Tap the **"Add Expense"** floating action button
2. Fill in the expense details:
   - **Title**: Name or description of the expense
   - **Amount**: Expense amount (decimal values supported)
   - **Date**: Select date using the date picker
3. Tap **"Add Expense"** to save

### Deleting an Expense
1. Find the expense in the list
2. Tap the red delete icon
3. Confirm deletion in the dialog

### Viewing Total Expenses
- The total is automatically calculated and displayed at the top of the home screen

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1          # State management
  hive: ^2.2.3              # Local database
  hive_flutter: ^1.1.0      # Hive Flutter integration
  intl: ^0.19.0             # Date formatting

dev_dependencies:
  hive_generator: ^2.0.1    # Code generation
  build_runner: ^2.4.6      # Build tools
```

## Key Components

### Expense Model
- Uses Hive annotations for database storage
- Extends `HiveObject` for easy CRUD operations
- Fields: title (String), amount (double), date (DateTime)

### ExpenseProvider
- Manages app state using `ChangeNotifier`
- Handles CRUD operations (Create, Read, Delete)
- Calculates total expenses automatically
- Notifies listeners on data changes

### Home Screen
- Displays total expense summary card
- Lists all expenses with formatted dates
- Delete functionality with confirmation
- Empty state with helpful message

### Add Expense Screen
- Form with validation
- Date picker integration
- Amount input with decimal support
- Success feedback with snackbar

## Screenshots

*(Add screenshots of your app here)*

## Future Enhancements

- 📊 Expense categories
- 📈 Charts and analytics
- 🔍 Search and filter functionality
- 📅 Date range filtering
- ✏️ Edit existing expenses
- 🎨 Custom themes
- 📤 Export data to CSV
- 💰 Budget tracking

## License

This project is open source and available under the MIT License.
