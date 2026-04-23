import 'package:flutter/material.dart';

class ReminderModel {
  final String title;
  final String time;
  final String category;
  final Color color;

  ReminderModel({
    required this.title,
    required this.time,
    required this.category,
    required this.color,
  });
}

// Mock data grouped by category
Map<String, List<ReminderModel>> groupedReminders = {
  "Work": [
    ReminderModel(
      title: "Project Sync",
      time: "10:00 AM",
      category: "Work",
      color: Colors.blue,
    ),
    ReminderModel(
      title: "Code Review",
      time: "02:00 PM",
      category: "Work",
      color: Colors.blue,
    ),
  ],
  "Personal": [
    ReminderModel(
      title: "Gym",
      time: "06:00 AM",
      category: "Personal",
      color: Colors.green,
    ),
    ReminderModel(
      title: "Buy Milk",
      time: "08:00 PM",
      category: "Personal",
      color: Colors.green,
    ),
  ],
  "Urgent": [
    ReminderModel(
      title: "Pay Rent",
      time: "11:59 PM",
      category: "Urgent",
      color: Colors.red,
    ),
  ],
};
