import 'dart:ffi';

import 'package:expense_tracker/widgets/add_expense.dart';
import 'package:expense_tracker/widgets/chart/chart.dart';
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
      title: "Ethiopia",
      amount: 231.46,
      date: DateTime.now(),
      category: Category.travel,
    ),
    Expense(
      title: "Chicken",
      amount: 26.99,
      date: DateTime.now(),
      category: Category.food,
    ),
  ];

  void addExpense() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext ctx) => AddExpense(onAddNewExpense: addNewExpense),
    );
  }

  // add_expense
  void addNewExpense(Expense newExpense) {
    setState(() {
      _expensesData.add(newExpense);
    });
  }

  // remove expense
  void _removeExpense(Expense newExpense) {
    final expenseIndex = _expensesData.indexOf(newExpense);

    setState(() {
      _expensesData.remove(newExpense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 5),
        content: Text("Expense deleted."),
        action: SnackBarAction(
          label: "Undo",
          onPressed: () {
            setState(() {
              _expensesData.insert(expenseIndex, newExpense);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget expenseContent = Center(
      child: Text(
        "No expenses found. Add some now!",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight(500)),
      ),
    );

    if (_expensesData.isNotEmpty) {
      setState(() {
        expenseContent = ExpensesList(
          expensesData: _expensesData,
          onRemoveExpense: _removeExpense,
        );
      });
    }
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter expenseTracker"),
        actions: [IconButton(onPressed: addExpense, icon: Icon(Icons.add))],
      ),
      body: Column(
        children: [
          Chart(expenses: _expensesData),
          Expanded(child: expenseContent),
        ],
      ),
    );
  }
}
