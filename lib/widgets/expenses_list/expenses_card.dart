import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class ExpensesCard extends StatelessWidget {
  const ExpensesCard({super.key, required this.expensesCard});

  final Expense expensesCard;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            Text(
              expensesCard.title,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Text('\$${expensesCard.amount.toStringAsFixed(2)}'),
                Spacer(),
                Row(
                  children: [
                    Icon(categoryIcons[expensesCard.category]),
                    SizedBox(width: 8),
                    Text(expensesCard.dateFormatter),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
