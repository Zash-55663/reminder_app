import 'package:flutter/material.dart';
import 'package:reminder_app/model/reminder_model/reminder_model.dart';

class ReminderProvider extends ChangeNotifier {
  // This is your data source
  final Map<String, List<ReminderModel>> _groupedReminders = {
    "Work": [],
    "Personal": [],
    "Urgent": [],
  };

  Map<String, List<ReminderModel>> get groupedReminders => _groupedReminders;

  void addReminder(ReminderModel newReminder) {
    _groupedReminders[newReminder.category]?.add(newReminder);

    notifyListeners();
  }

  void deleteReminder(ReminderModel task) {
    _groupedReminders[task.category]?.remove(task);

    notifyListeners();
  }

  void updateReminder(ReminderModel oldTask, ReminderModel newTask) {
    int index = _groupedReminders[oldTask.category]!.indexOf(oldTask);
    if (index != -1) {
      _groupedReminders[oldTask.category]![index] = newTask;
      notifyListeners();
    }
  }
}
