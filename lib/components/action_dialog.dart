import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reminder_app/model/reminder_model/reminder_model.dart';
import 'package:reminder_app/provider/reminder_provider/reminder_provider.dart';
import 'package:reminder_app/view/reminder_edit/reminder_edit_screen.dart';

class ActionDialog {
  void showActionDialog(BuildContext context, ReminderModel task) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(task.title),
          content: const Text("What would you like to do with this reminder?"),
          actions: [
            // Delete Option
            TextButton(
              onPressed: () {
                Provider.of<ReminderProvider>(
                  context,
                  listen: false,
                ).deleteReminder(task);
                Navigator.pop(context);
              },
              child: const Text("DELETE", style: TextStyle(color: Colors.red)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ReminderEditScreen(existingReminder: task),
                  ),
                );
              },
              child: const Text("EDIT"),
            ),
          ],
        );
      },
    );
  }
}
