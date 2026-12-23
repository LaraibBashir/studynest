import 'package:flutter/material.dart';
import '../models/session.dart';

class SessionCard extends StatelessWidget {
  final Session session;

  const SessionCard({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    bool isDone = session.status == 'Done';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  session.subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 12),
                    const SizedBox(width: 4),
                    Text(session.date, style: const TextStyle(fontSize: 11)),
                    const SizedBox(width: 14),
                    const Icon(Icons.access_time, size: 12),
                    const SizedBox(width: 4),
                    Text(session.time, style: const TextStyle(fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: isDone ? const Color(0xFFD9F2E3) : const Color(0xFFFDE8C8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              session.status,
              style: TextStyle(
                fontSize: 10,
                color: isDone ? Colors.green : Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
