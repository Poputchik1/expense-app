import 'package:expense_app/widgets/expense_item.dart';
import 'package:flutter/material.dart';
import 'package:expense_app/models/expense.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList(this._removeExpense, {super.key, required this.expenses});
  final void Function(ExpenseData expense) _removeExpense;
  final List<ExpenseData> expenses;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        return Dismissible(
          background: Container(
            color: const Color.fromARGB(255, 87, 16, 16),
            margin: EdgeInsets.symmetric(
              horizontal: Theme.of(context).cardTheme.margin?.horizontal != null
                  ? Theme.of(context).cardTheme.margin!.horizontal
                  : 16,
            ),
          ),
          key: ValueKey(expenses[index].id),
          onDismissed: (direction) {
            _removeExpense(expenses[index]);
          },
          child: ExpenseItem(expenses[index]),
        );
      },
    );
  }
}
