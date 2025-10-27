# Quick Start Guide

## Running the App

### First Time Setup
```bash
# Install dependencies
flutter pub get

# Generate Hive adapters
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Subsequent Runs
```bash
flutter run
```

## Development Commands

### Hot Reload
Press `r` in the terminal while the app is running to hot reload changes.

### Hot Restart
Press `R` in the terminal to perform a full restart.

### Analyze Code
```bash
flutter analyze
```

### Format Code
```bash
flutter format lib/
```

### Clean Build
```bash
flutter clean
flutter pub get
```

## Regenerating Hive Adapters

If you modify the `Expense` model, regenerate the adapter:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Troubleshooting

### Issue: Hive adapter not found
**Solution:** Run the build_runner command to generate the adapter:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Issue: Provider errors
**Solution:** Make sure you're accessing the provider within a widget that has access to the ChangeNotifierProvider in the widget tree.

### Issue: Data not persisting
**Solution:** Ensure Hive is initialized before accessing the box:
- Check that `Hive.initFlutter()` is called in `main()`
- Verify that the adapter is registered

## App Architecture

```
User Action → UI (Screens) → Provider (State Management) → Hive (Database)
                     ↓
            UI Updates via Consumer
```

## Key Files to Modify

- **Add new features:** Extend `ExpenseProvider` in `lib/providers/expense_provider.dart`
- **Modify UI:** Edit screens in `lib/screens/`
- **Change data model:** Update `lib/models/expense.dart` (then regenerate adapter)
- **App theme:** Modify `ThemeData` in `lib/main.dart`

## Testing the App

1. Run the app: `flutter run`
2. Add a test expense with sample data
3. Verify it appears in the list
4. Check that the total updates correctly
5. Delete the expense and confirm deletion
6. Restart the app to verify data persistence

## Tips

- All data is stored locally on the device
- The database file is located at: `applicationDocumentsDirectory/expenses.hive`
- Use Flutter DevTools for debugging: Run `flutter run` then press `d` to open DevTools
- For better performance on large lists, consider implementing pagination

