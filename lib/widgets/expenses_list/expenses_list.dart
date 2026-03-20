import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_card.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.expensesData,
    required this.onRemoveExpense,
  });

  final List<Expense> expensesData;
  final void Function(Expense newExpense) onRemoveExpense;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expensesData.length,
      itemBuilder: (ctx, index) => Dismissible(
        background: Container(color: Theme.of(context).colorScheme.error),
        onDismissed: (direction) {
          onRemoveExpense(expensesData[index]);
        },
        key: ValueKey(expensesData[index]),
        child: ExpensesCard(expensesCard: expensesData[index]),
      ),
    );
  }
}
