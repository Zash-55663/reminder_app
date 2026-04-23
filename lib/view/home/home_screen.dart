import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reminder_app/components/action_dialog.dart';
import 'package:reminder_app/components/reminder_card.dart';
import 'package:reminder_app/provider/reminder_provider/reminder_provider.dart';
import 'package:reminder_app/view/reminder_create/reminder_create_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Reminders")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ReminderCreateScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
      body: Consumer<ReminderProvider>(
        builder: (context, provider, child) {
          var data = provider.groupedReminders;
          {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: data.keys.map((categoryName) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Title
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        categoryName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: data[categoryName]!.length,
                        itemBuilder: (context, index) {
                          final task = data[categoryName]![index];
                          return InkWell(
                            onTap: () =>
                                ActionDialog().showActionDialog(context, task),
                            child: ReminderCard(
                              task: data[categoryName]![index],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              }).toList(),
            );
          }
        },
      ),
    );
  }
}
