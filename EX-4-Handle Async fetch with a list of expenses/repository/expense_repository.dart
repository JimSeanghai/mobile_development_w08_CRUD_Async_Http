import '../models/expense.dart';

class ExpenseRepository {

  // original code before change

  // Expense singelExpense = Expense(amount: 45, title: "fake");

  // Future<Expense> fetchExpense() {
  //   // Simulate 5 seconds before returnning the success fetch
  //   return Future.delayed(Duration(seconds: 5), () {
  //     return singelExpense;
  //   });
  // }

  // change

  final List<Expense> expense = [
    Expense(title: "fake", amount: 45),
    Expense(title: "ekaf", amount: 54),
  ];
    Future<List<Expense>> fetchExpense() {
    // Simulate 5 seconds before returnning the success fetch
    return Future.delayed(Duration(seconds: 5), () {
      return expense;
    });
  }
  
}

class ExpenseException implements Exception {
  final String message;
  ExpenseException(this.message);

  @override
  String toString() => message;
}

final ExpenseRepository expenseRepository =
    ExpenseRepository(); // global access for now
