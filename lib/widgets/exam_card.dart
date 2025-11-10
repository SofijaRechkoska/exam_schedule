import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  const ExamCard({required this.exam, super.key});

  @override
  Widget build(BuildContext context) {
    final bool isPassed = exam.isPassed;

    final gradient = isPassed
        ? [Colors.grey.shade400.withOpacity(0.2), Colors.grey.shade200.withOpacity(0.1)]
        : [const Color(0xFF7F00FF).withOpacity(0.2), const Color(0xFF00B4DB).withOpacity(0.15)];

    final textColor = isPassed ? Colors.white70 : Colors.white;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        exam.subjectName,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          decoration: isPassed ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    Icon(
                      isPassed ? Icons.check_circle_rounded : Icons.schedule_rounded,
                      color: isPassed ? Colors.greenAccent : Colors.cyanAccent,
                      size: 26,
                    ),
                  ],
                ),
                
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.calendar_month, color: textColor, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      DateFormat('dd MMM yyyy, HH:mm', 'mk').format(exam.dateTime),
                      style: TextStyle(color: textColor, fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                Row(
                  children: [
                    Icon(Icons.meeting_room_rounded, color: textColor, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        exam.rooms.join(' / '),
                        style: TextStyle(color: textColor.withOpacity(0.9), fontSize: 15),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                if (isPassed)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 255, 0, 0).withOpacity(0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'ПОМИНАТ ИСПИТ',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
