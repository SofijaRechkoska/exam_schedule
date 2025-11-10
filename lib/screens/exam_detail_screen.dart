import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;
  const ExamDetailScreen({required this.exam, super.key});

  String _getTimeRemaining(DateTime date) {
    final diff = date.difference(DateTime.now());
    if (diff.isNegative) return 'Испитот е одржан';
    return '${diff.inDays} дена, ${diff.inHours % 24} часа';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFF4C1D3D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
        exam.subjectName,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: const LinearGradient(
              colors: [
              Color(0xFF4C1D3D),
              Color(0xFF852E4E),
              Color(0xFFA33757),
              Color(0xFFDC586D),
              Color(0xFF4C1D3D),
            ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text(
                DateFormat('EEEE, dd MMMM yyyy HH:mm', 'mk').format(exam.dateTime),
                style: const TextStyle(color: Colors.white70, fontSize: 18),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(Icons.meeting_room, color:  Color.fromARGB(255, 169, 223, 250)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      exam.rooms.join(' / '),
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Text(
                '⏳ ${_getTimeRemaining(exam.dateTime)}',
                style: const TextStyle(
                  color: Color.fromARGB(255, 169, 223, 250),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7F00FF),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                  label: const Text('Назад', style: TextStyle(color: Colors.white)),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
