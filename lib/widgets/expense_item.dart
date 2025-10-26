import 'package:flutter/material.dart';

import 'package:expense_app/models/expense.dart';

class ExpenseItem extends StatelessWidget {
  const ExpenseItem(this.item, {super.key});
  final ExpenseData item;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.title),
            SizedBox(height: 4),
            Row(
              children: [
                Text('\$${item.amount.toStringAsFixed(2)}'),

                Spacer(),

                Row(
                  children: [
                    Icon(categoryIcons[item.category]),
                    SizedBox(width: 8),
                    Text(item.formattedDate),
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
