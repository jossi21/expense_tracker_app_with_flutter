import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _expensesData = [
    Expense(
      title: "Flutter Course",
      amount: 12.45,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: "Cinema",
      amount: 20.460,
      date: DateTime.now(),
      category: Category.leisure,
    ),
    Expense(
      title: "chicken",
      amount: 120.34,
      date: DateTime.now(),
      category: Category.food,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 117, 81, 179),
        title: Text("Flutter expenseTracker"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.add),
            style: IconButton.styleFrom(foregroundColor: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Text("The Chart"),
          Expanded(child: ExpensesList(expensesData: _expensesData)),
        ],
      ),
    );
  }
}
