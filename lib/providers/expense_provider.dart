import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  late Box<Expense> _expenseBox;
  List<Expense> _expenses = [];

  List<Expense> get expenses => _expenses;

  double get totalExpenses {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  Future<void> loadExpenses() async {
    _expenseBox = await Hive.openBox<Expense>('expenses');
    _expenses = _expenseBox.values.toList();
    notifyListeners();
  }

  Future<void> addExpense(String title, double amount, DateTime date) async {
    final expense = Expense(
      title: title,
      amount: amount,
      date: date,
    );
    await _expenseBox.add(expense);
    _expenses = _expenseBox.values.toList();
    notifyListeners();
  }

  Future<void> deleteExpense(int index) async {
    await _expenses[index].delete();
    _expenses = _expenseBox.values.toList();
    notifyListeners();
  }
}

