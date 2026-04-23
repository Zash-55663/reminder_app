import 'package:flutter/material.dart';
import 'package:reminder_app/model/reminder_model/reminder_model.dart';

class ReminderCard extends StatelessWidget {
  final ReminderModel task;
  const ReminderCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: task.color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: task.color.withValues(alpha: .5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            task.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16),
              const SizedBox(width: 4),
              Text(task.time),
            ],
          ),
        ],
      ),
    );
  }
}
