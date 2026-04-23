import 'package:flutter/material.dart';

class CategoryModel {
  final String label;
  final Color color;
  final IconData icon;

  CategoryModel({required this.label, required this.color, required this.icon});
}

List<CategoryModel> categories = [
  CategoryModel(label: "Work", color: Colors.blue, icon: Icons.work),
  CategoryModel(label: "Personal", color: Colors.green, icon: Icons.person),
  CategoryModel(
    label: "Urgent",
    color: Colors.red,
    icon: Icons.notification_important,
  ),
];
