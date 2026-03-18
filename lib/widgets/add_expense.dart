import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key, required this.onAddNewExpense});

  final void Function(Expense newExpense) onAddNewExpense;
  @override
  State<AddExpense> createState() {
    return _AddExpenseState();
  }
}

class _AddExpenseState extends State<AddExpense> {
  final _titleController = TextEditingController();
  final _amountInput = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.food;

  // the function that valid the input data
  void _inputDataValidator() {
    final _enteredDate = _selectedDate;
    final _enteredTitle = _titleController.text.trim().isEmpty;
    final changeAmount = double.tryParse(_amountInput.text);
    final _enteredAmount = (changeAmount == null) || (changeAmount <= 0);

    if ((_enteredTitle) || (_enteredAmount) || (_enteredDate == null)) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text("Invalid input"),
          content: Text(
            "Please make sure a valid title, amount, date and category was entered!  ",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight(400)),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Okay"),
            ),
          ],
        ),
      );
      return;
    } else {
      final title = _titleController.text.trim();
      final amount = changeAmount;
      DateTime date = _selectedDate!;
      Category category = _selectedCategory;

      widget.onAddNewExpense(
        Expense(title: title, amount: amount, date: date, category: category),
      );

      Navigator.pop(context);
    }
  }

  void _dayPicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final lastDate = now;
    final pickedDate = await showDatePicker(
      context: context,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    setState(() {
      _selectedDate = pickedDate;
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountInput.dispose();
    super.dispose();
  }

  // the function that clear the input data and navigate to home screen
  void clearInputs() {
    _titleController.clear();
    _amountInput.clear();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 50, 20, 20),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            maxLength: 60,
            decoration: InputDecoration(label: Text("Title")),
          ),
          SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _amountInput,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: Text("amount"),
                    prefix: Text("\$ "),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      _selectedDate == null
                          ? "No selected date"
                          : formatter.format(_selectedDate!),
                    ),
                    IconButton(
                      onPressed: _dayPicker,
                      icon: Icon(Icons.calendar_month),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              DropdownButton(
                value: _selectedCategory,
                items: Category.values
                    .map(
                      (category) => DropdownMenuItem(
                        value: category,
                        child: Text(category.name.toUpperCase()),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),
              Spacer(),
              TextButton(onPressed: clearInputs, child: Text("Cancel")),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: _inputDataValidator,
                child: Text("Save Expense"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
