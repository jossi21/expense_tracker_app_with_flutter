import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_card.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({super.key, required this.expensesData});

  final List<Expense> expensesData;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expensesData.length,
      itemBuilder: (ctx, index) =>
          ExpensesCard(expensesCard: expensesData[index]),
    );
  }
}
