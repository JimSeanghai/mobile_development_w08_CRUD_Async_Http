import '../models/expense.dart';
import '../repository/expense_repository.dart';

void main() async {
  print("Fetching expense");

  // Expense expense = await expenseRepository.fetchExpense();
  // print("  expense fetched : ${expense.title}");

  // access  list

  List<Expense> expense = await expenseRepository.fetchExpense();
  for (var exp in expense) {
    print(" expense fetched : ${exp.title} and amount: ${exp.amount}");
  }
}
