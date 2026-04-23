import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reminder_app/model/category_model/category_model.dart';
import 'package:reminder_app/model/reminder_model/reminder_model.dart';
import 'package:reminder_app/provider/reminder_provider/reminder_provider.dart';

class ReminderCreateScreen extends StatefulWidget {
  const ReminderCreateScreen({super.key});

  @override
  State<ReminderCreateScreen> createState() => _ReminderCreateScreenState();
}

class _ReminderCreateScreenState extends State<ReminderCreateScreen> {
  final TextEditingController _taskController = TextEditingController();

  CategoryModel selectedCategory = categories[0];

  TimeOfDay selectedTime = TimeOfDay.now();

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Reminder"),
        actions: [
          IconButton(
            onPressed: () {
              final newReminder = ReminderModel(
                title: _taskController.text,
                category: selectedCategory.label,
                color: selectedCategory.color,
                time: selectedTime.format(context),
              );

              Provider.of<ReminderProvider>(
                context,
                listen: false,
              ).addReminder(newReminder);
              if (_taskController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please enter a title!")),
                );
                return;
              }

              Navigator.pop(context);
            },
            icon: Icon(Icons.save),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _taskController,
              decoration: InputDecoration(
                hintText: "What needs to be done?",
                prefixIcon: Icon(
                  selectedCategory.icon,
                  color: selectedCategory.color,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Select Category",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final isSelected = selectedCategory.label == cat.label;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(cat.label),
                      selected: isSelected,
                      selectedColor: cat.color.withValues(alpha: 0.2),
                      onSelected: (bool selected) {
                        setState(() {
                          selectedCategory = cat;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Set Time",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ListTile(
              onTap: () => _selectTime(context),
              leading: Icon(Icons.access_time, color: selectedCategory.color),
              title: Text(
                "Reminder Time: ${selectedTime.format(context)}",
                style: const TextStyle(fontSize: 16),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
